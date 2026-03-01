CFLAGS = -g -std=c++20 -O2
LDFLAGS = -lglfw -lvulkan -ldl -lpthread -lX11 -lXxf86vm -lXrandr -lXi

game: main.cpp tiny_obj_loader.h
	export NV_ALLOW_RAYTRACING_VALIDATION=1
	g++ $(CFLAGS) -o game main.cpp $(LDFLAGS)

.PHONY: test clean

run: game
	./game

clean:
	rm -f game
