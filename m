From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium/Electron applications can no longer find libGL/etc.
Date: Wed, 22 Nov 2023 02:28:48 +0000
Message-ID: <269104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269104
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Electron applications fail to initialize hardware rendering (X11) or fail to start entirely (Wayland) due to issues finding libGL/libEGL.

Output from Element Desktop:
```
[2296629:1121/211753.496031:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2296629:1121/211753.496110:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2296629:1121/211753.496139:ERROR:gl_display.cc(790)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[2296629:1121/211753.496220:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2296629:1121/211753.496253:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2296629:1121/211753.496280:ERROR:gl_display.cc(790)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[2296629:1121/211753.496305:ERROR:gl_display.cc(824)] Initialization of all EGL display types failed.
[2296629:1121/211753.496332:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[2296629:1121/211753.497168:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2296629:1121/211753.497208:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2296629:1121/211753.497238:ERROR:gl_display.cc(790)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[2296629:1121/211753.497307:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2296629:1121/211753.497340:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2296629:1121/211753.497373:ERROR:gl_display.cc(790)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[2296629:1121/211753.497402:ERROR:gl_display.cc(824)] Initialization of all EGL display types failed.
[2296629:1121/211753.497426:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[2296629:1121/211753.498238:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
```
I have bisected this to be a result of 2c0a4f46b95cdd7403ff35f9c5a2a4805fc051f2.
```
2c0a4f46b95cdd7403ff35f9c5a2a4805fc051f2 is the first bad commit
commit 2c0a4f46b95cdd7403ff35f9c5a2a4805fc051f2
Author: Alyssa Ross <hi@alyssa.is>
Date:   Mon Sep 25 18:06:09 2023 +0000

    cairo: 1.16.0 -> 1.18.0
    
     - libiconv and expat are no longer used.
     - libintl and xcbutil no longer appear to be used.
     - The GL backend has been removed.
     - We can no longer disable PDF support, since something always
       propagates zlib.
     - Not sure whether the Requires.private is still needed, so I've left
       it.

 pkgs/development/libraries/cairo/default.nix | 162 +++++++++------------------
 1 file changed, 53 insertions(+), 109 deletions(-)
````

I am guessing this is a result of Cairo's GL backend being removed. Apparently, it was the only reason why libGL was being added into the environment for Electron apps. So probably, the answer is to propagate libGL into Electron apps. However, maybe it's worth investigating individually a lot of the different cases where this is happening. Should GTK itself be including libGL?

Note: I have not investigated much yet. This may not apply to apps that use older or prepackaged Electron bins.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run .#element-desktop` or `nix run .#element-desktop-wayland`

### Expected behavior
Electron applications should find libGL/libEGL.

### Notify maintainers

@travisbhartwell
@manveru
@prusnak

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269104
