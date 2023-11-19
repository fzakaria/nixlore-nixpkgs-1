From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium/electron/element-desktop on wayland fails to find libEGL.so
Date: Sun, 19 Nov 2023 12:19:08 +0000
Message-ID: <268490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268490
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Running `element-desktop` (from current unstable, 1.11.47) on Wayland doesn't open a window, but the notification icon is there and element-desktop does not crash.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `element-desktop` from current nixos-unstable on Wayland

### Expected behavior
`element-desktop` should open.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

Relevant parts of the log:
```
[21803:1119/123816.722060:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[21803:1119/123816.722150:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[21803:1119/123816.722184:ERROR:gl_display.cc(790)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[21803:1119/123816.722273:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[21803:1119/123816.722311:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[21803:1119/123816.722339:ERROR:gl_display.cc(790)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[21803:1119/123816.722364:ERROR:gl_display.cc(824)] Initialization of all EGL display types failed.
[21803:1119/123816.722393:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
```
This issue can be fixed by wrapping element-desktop with `--prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ pkgs.libglvnd ]}"`.

See also #243372 and #249853 for a similar issue happening with VSCode. The correct fix would probably be to unbundle `libglvnd` from `electron` itself and use our packaged `libglvnd` directly.

### Notify maintainers

@Ma27 @yu-re-ka

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.1-zen1, NixOS, 23.11 (Tapir), 23.11.20231117.c757e9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(sophie): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/etc/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268490
