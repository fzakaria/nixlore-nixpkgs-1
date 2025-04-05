From: "husjon" <husjon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcv-rack 2.6.0: Fails to launch with segfault
Date: Sat, 05 Apr 2025 11:23:32 +0000
Message-ID: <393113.c2780671499@nixpkgs.nixlore.dev>
In-Reply-To: <393113@nixpkgs.nixlore.dev>
References: <393113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393113#issuecomment-2780671499
X-GitHub-Login: husjon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I switched my laptop from unstable to 24.11 however I unfortunately still get the same segfault, my laptop also use Hyprland.

On the different channels I get the following outputs:
```
Unstable  /nix/store/rw41jx2l2fr1mzd696f89407c7q9hsbs-vcv-rack-2.6.3
24.11     /nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3
```

Both end up failing with libc.
```
# unstable
[1.677 info adapters/standalone.cpp:274 main] Running window
[1.677 warn src/window/Window.cpp:258 errorCallback] GLFW error 65550: X11: Platform not initialized
[1.677 fatal adapters/standalone.cpp:49 fatalSignalHandler] Fatal signal 11. Stack trace:
./result/bin/Rack: ?? +0x404e1f
/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6: ?? +0xd7a40f30
/nix/store/wfrgia7qj3ijrxl9irsqvjfz20qqx5fm-libX11-1.8.12/lib/libX11.so.6: XkbGetState +0x18
/nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3/lib/libRack.so: rack::window::Window::getMods() +0x2d
/nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3/lib/libRack.so: rack::widget::EventState::handleHover(rack::math::Vec, rack::math::Vec) +0x9b
/nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3/lib/libRack.so: rack::window::Window::step() +0x1ed
/nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3/lib/libRack.so: rack::window::Window::run() +0x28
./result/bin/Rack: main +0x9f6
/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6: ?? +0xd7a2a1fe
/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6: __libc_start_main +0x89
./result/bin/Rack: ?? +0x404c35


# 24.11
[2.315 info adapters/standalone.cpp:274 main] Running window
[2.316 warn src/window/Window.cpp:258 errorCallback] GLFW error 65550: X11: Platform not initialized
[2.317 fatal adapters/standalone.cpp:49 fatalSignalHandler] Fatal signal 11. Stack trace:
./result/bin/Rack: ?? +0x404e1f
/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6: ?? +0x29e40f30
/nix/store/wfrgia7qj3ijrxl9irsqvjfz20qqx5fm-libX11-1.8.12/lib/libX11.so.6: XkbGetState +0x18
/nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3/lib/libRack.so: rack::window::Window::getMods() +0x2d
/nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3/lib/libRack.so: rack::widget::EventState::handleHover(rack::math::Vec, rack::math::Vec) +0x9b
/nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3/lib/libRack.so: rack::window::Window::step() +0x1ed
/nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3/lib/libRack.so: rack::window::Window::run() +0x28
./result/bin/Rack: main +0x9f6
/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6: ?? +0x29e2a1fe
/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6: __libc_start_main +0x89
./result/bin/Rack: ?? +0x404c35
```
