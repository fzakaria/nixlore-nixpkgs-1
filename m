From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium/electron/element-desktop on wayland fails to find libEGL.so
Date: Sun, 19 Nov 2023 21:57:47 +0000
Message-ID: <268490.c1817990312@nixpkgs.nixlore.dev>
In-Reply-To: <268490@nixpkgs.nixlore.dev>
References: <268490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268490#issuecomment-1817990312
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm receiving the same error:

Click to show error output
```
[1283613:1119/214723.538315:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[1283613:1119/214723.538442:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[1283613:1119/214723.538487:ERROR:gl_display.cc(790)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[1283613:1119/214723.538601:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[1283613:1119/214723.538653:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[1283613:1119/214723.538704:ERROR:gl_display.cc(790)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[1283613:1119/214723.538733:ERROR:gl_display.cc(824)] Initialization of all EGL display types failed.
[1283613:1119/214723.538763:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[1283613:1119/214723.540317:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[1283613:1119/214723.540383:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[1283613:1119/214723.540417:ERROR:gl_display.cc(790)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[1283613:1119/214723.540497:ERROR:angle_platform_impl.cc(44)] Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1066 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[1283613:1119/214723.540552:ERROR:gl_display.cc(520)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[1283613:1119/214723.540595:ERROR:gl_display.cc(790)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[1283613:1119/214723.540633:ERROR:gl_display.cc(824)] Initialization of all EGL display types failed.
[1283613:1119/214723.540666:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[1283613:1119/214723.541885:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
```
However Element Desktop *does* open, but it runs at a very choppy framerate. So it works, but appears to be running without GPU acceleration.

I'm on GNOME Wayland, `x86_64-linux` with an Intel i7-6700K CPU and AMD Vega 64 GPU, tracking nixpkgs c757e9bd77b16ca2e03c89bf8bc9ecb28e0c06ad.
