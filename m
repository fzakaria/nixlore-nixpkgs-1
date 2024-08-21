From: "peacememories" <peacememories@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: godot_4: fails to run in non-NixOS system likely due to missing OpenGL runtime dependency
Date: Wed, 21 Aug 2024 20:41:57 +0000
Message-ID: <336400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336400
X-GitHub-Login: peacememories
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When using Godot 4.3 from nix flakes on a non-nixos installation, the game crashes with the following output:

```console
Godot Engine v4.3.stable.nixpkgs.77dcf97d8 - https://godotengine.org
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
[1] /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6(+0x405c0) [0x7f538ea035c0] (??:0)
[2] godot4() [0x1297518] (??:0)
[3] godot4() [0x4ca5ce] (??:0)
[4] godot4() [0x4cb066] (??:0)
[5] godot4() [0x4715eca] (??:0)
[6] godot4() [0x47ae483] (??:0)
[7] godot4() [0x470d002] (??:0)
[8] godot4() [0x421295] (??:0)
[9] /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6(+0x2a14e) [0x7f538e9ed14e] (??:0)
[10] /nix/store/5adwdl39g3k9a2j0qadvirnliv4r7pwd-glibc-2.39-52/lib/libc.so.6(__libc_start_main+0x89) [0x7f538e9ed209] (??:0)
[11] godot4() [0x43e615] (??:0)
-- END OF BACKTRACE --
================================================================
fish: Job 1, 'godot4' terminated by signal SIGABRT (Abort)
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install nix on [Bazzite](https://bazzite.gg/) (I assume this is true for other distros as well)
2. run `nix run nixpkgs#godot_4`

### Expected behavior

The Godot 4 project selection screen should open.

### Additional context

It seems that this is caused by some of the opengl/mesa runtime missing. [This discussion](https://discourse.nixos.org/t/egl-ext-platform-base-not-supported-after-upgrade-moving-to-flakes/29521) seems to revolve around a similar problem, but the solution is not applicable for me since I do not have a NixOS configuration.

Maybe Bazzite does not expose the right egl runtime features, but I don't know how to check that right now and I would also assume Nix would install its own version of mesa or whatever the application needs.

### Notify maintainers

@shiryel 
@superherointj 

### Metadata

```console
fetching github input 'github:NixOS/nixpkgs/nixpkgs-unstable'
these 2 paths will be fetched (0.02 MiB download, 0.06 MiB unpacked):
  /nix/store/2i8ml3prk338gmf6zfzy6z1pazifdy57-nix-info
  /nix/store/hix7sl0wxajb5aq14afjdvzc3w0i8b14-stdenv-linux
copying path '/nix/store/2i8ml3prk338gmf6zfzy6z1pazifdy57-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/hix7sl0wxajb5aq14afjdvzc3w0i8b14-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.4-201.fsync.fc40.x86_64, Bazzite, 40.20240819.0 (Kinoite), 9633da0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0`
 - nixpkgs: `/nix/store/2d55is03vs1fkfyyklqfjcfwibjgfm6f-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336400
