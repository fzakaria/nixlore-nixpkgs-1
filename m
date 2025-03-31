From: "husjon" <husjon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcv-rack 2.6.0: Fails to launch with segfault
Date: Mon, 31 Mar 2025 11:02:45 +0000
Message-ID: <393113.c2765890331@nixpkgs.nixlore.dev>
In-Reply-To: <393113@nixpkgs.nixlore.dev>
References: <393113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393113#issuecomment-2765890331
X-GitHub-Login: husjon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for giving [#332358](https://github.com/NixOS/nixpkgs/pull/332358) a spin, [@husjon](https://github.com/husjon). I'm a bit surprised to see the version number 2.6.0 being reported in the [gist you mentioned](https://gist.github.com/husjon/feb15961750f184668f71b01405cdf59) as well as the output path; I would've expected 2.6.3.

Yeah sorry about that, I had forgotten to tack on `-b` when I cloned your fork.
I get the same error as @Herschenglime.
I've updated my gist with logs from 2.6.3.

I also see is with 2.6.3, the dialog box asking to clear out the patch due to failure to launch either has invisible character or has not been able to populate the text (same as mentioned earlier in 2.6.2 https://github.com/NixOS/nixpkgs/issues/393113#issuecomment-2759525114)

I did also try to create a completely empty template patch using 2.5.1 but it still segfaults.
```
[0.153 info adapters/standalone.cpp:239 main] Creating window
[0.197 info src/window/Window.cpp:292 Window] Window content scale: 1.000000
[0.239 info src/window/Window.cpp:344 Window] Renderer: AMD AMD Radeon RX 7800 XT (radeonsi, navi32, LLVM 19.1.7, DRM 3.61, 6.13.5)
[0.239 info src/window/Window.cpp:345 Window] OpenGL: 4.6 (Compatibility Profile) Mesa 25.0.2
[0.244 info src/window/Window.cpp:60 loadFile] Loaded font /nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3/share/vcv-rack/res/fonts/DejaVuSans.ttf
[0.246 info src/window/Window.cpp:60 loadFile] Loaded font /nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3/share/vcv-rack/res/fonts/NotoSansJP-Medium.otf
[0.250 info src/window/Window.cpp:60 loadFile] Loaded font /nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3/share/vcv-rack/res/fonts/NotoSansSC-Medium.otf
[0.250 info src/window/Window.cpp:60 loadFile] Loaded font /nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3/share/vcv-rack/res/fonts/NotoEmoji-Medium.ttf
[0.250 info src/patch.cpp:367 loadAutosave] Loading autosave /home/husjon/.local/share/Rack2/autosave/patch.json
[0.250 info src/patch.cpp:522 fromJson] Patch was made with Rack 2.5.1, current Rack version is 
[0.250 info adapters/standalone.cpp:274 main] Running window
[0.250 warn src/window/Window.cpp:258 errorCallback] GLFW error 65550: X11: Platform not initialized
[0.250 fatal adapters/standalone.cpp:49 fatalSignalHandler] Fatal signal 11. Stack trace:
/nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3/bin/Rack: ?? +0x404e1f
/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6: ?? +0x1da40f30
/nix/store/wfrgia7qj3ijrxl9irsqvjfz20qqx5fm-libX11-1.8.12/lib/libX11.so.6: XkbGetState +0x18
/nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3/lib/libRack.so: rack::window::Window::getMods() +0x2d
/nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3/lib/libRack.so: rack::widget::EventState::handleHover(rack::math::Vec, rack::math::Vec) +0x9b
/nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3/lib/libRack.so: rack::window::Window::step() +0x1ed
/nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3/lib/libRack.so: rack::window::Window::run() +0x28
/nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3/bin/Rack: main +0x9f6
/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6: ?? +0x1da2a1fe
/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6: __libc_start_main +0x89
/nix/store/k4d261l4piamfgbq905vai0vgwgz1snk-vcv-rack-2.6.3/bin/Rack: ?? +0x404c35
```
