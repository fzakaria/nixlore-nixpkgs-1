From: "peacememories" <peacememories@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot_4: fails to run in non-NixOS system likely due to missing OpenGL runtime dependency
Date: Wed, 21 Aug 2024 20:50:56 +0000
Message-ID: <336400.c2302990916@nixpkgs.nixlore.dev>
In-Reply-To: <336400@nixpkgs.nixlore.dev>
References: <336400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336400#issuecomment-2302990916
X-GitHub-Login: peacememories
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried three more things:

1. Running godot in native wayland mode crashes with more messages, but in essence the same error:

```console
Godot Engine v4.3.stable.nixpkgs.77dcf97d8 - https://godotengine.org
WARNING: EGL: EGL_EXT_platform_base not found during init, using default platform.
     at: initialize (drivers/egl/egl_manager.cpp:375)
ERROR: Can't get a valid initial EGL display.
   at: initialize (drivers/egl/egl_manager.cpp:382)
WARNING: Your video card drivers seem not to support the required OpenGL version, switching to OpenGLES.
     at: DisplayServerWayland (platform/linuxbsd/wayland/display_server_wayland.cpp:1430)
WARNING: EGL: EGL_EXT_platform_base not found during init, using default platform.
     at: initialize (drivers/egl/egl_manager.cpp:375)
ERROR: Can't get a valid initial EGL display.
   at: initialize (drivers/egl/egl_manager.cpp:382)
ERROR: Could not initialize GLES3.
   at: DisplayServerWayland (platform/linuxbsd/wayland/display_server_wayland.cpp:1448)
ERROR: Can't create the Wayland display server.
   at: create_func (platform/linuxbsd/wayland/display_server_wayland.cpp:1311)
ERROR: Parameter "fbc" is null.
   at: _create_context (platform/linuxbsd/x11/gl_manager_x11.cpp:162)
WARNING: Your video card drivers seem not to support the required OpenGL version, switching to OpenGLES.
     at: DisplayServerX11 (platform/linuxbsd/x11/display_server_x11.cpp:6232)
WARNING: EGL: EGL_EXT_platform_base not found during init, using default platform.
     at: initialize (drivers/egl/egl_manager.cpp:375)

================================================================
handle_crash: Program crashed with signal 11
Engine version: Godot Engine v4.3.stable.nixpkgs (77dcf97d82cbfe4e4615475fa52ca03da645dbd8)
Dumping the backtrace. Please include this when reporting the bug to the project developer.
[1] /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6(+0x405c0) [0x7fcb80f395c0] (??:0)
[2] /nix/store/j0j1b9vavls87mds02mjdl7ayjfawby3-godot4-4.3-stable/bin/godot4() [0x1297518] (??:0)
[3] /nix/store/j0j1b9vavls87mds02mjdl7ayjfawby3-godot4-4.3-stable/bin/godot4() [0x4ca5ce] (??:0)
[4] /nix/store/j0j1b9vavls87mds02mjdl7ayjfawby3-godot4-4.3-stable/bin/godot4() [0x4cb066] (??:0)
[5] /nix/store/j0j1b9vavls87mds02mjdl7ayjfawby3-godot4-4.3-stable/bin/godot4() [0x4715eca] (??:0)
[6] /nix/store/j0j1b9vavls87mds02mjdl7ayjfawby3-godot4-4.3-stable/bin/godot4() [0x47b046c] (??:0)
[7] /nix/store/j0j1b9vavls87mds02mjdl7ayjfawby3-godot4-4.3-stable/bin/godot4() [0x470d002] (??:0)
[8] /nix/store/j0j1b9vavls87mds02mjdl7ayjfawby3-godot4-4.3-stable/bin/godot4() [0x421295] (??:0)
[9] /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6(+0x2a14e) [0x7fcb80f2314e] (??:0)
[10] /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6(__libc_start_main+0x89) [0x7fcb80f23209] (??:0)
[11] /nix/store/j0j1b9vavls87mds02mjdl7ayjfawby3-godot4-4.3-stable/bin/godot4() [0x43e615] (??:0)
-- END OF BACKTRACE --
================================================================
fish: Job 1, 'nix run nixpkgs#godot_4 -- --di…' terminated by signal SIGABRT (Abort)
```

2. Installing and running Godot via Flatpak works fine
3. Downloading and running the official Godot executable also works fine. This makes it pretty unlikely that my Bazzite install is missing some runtime components for Godot to work that cannot be provided by nixpkgs.
