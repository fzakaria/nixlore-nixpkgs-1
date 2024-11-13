From: "PoSayDone" <PoSayDone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] figma-linux: 0.11.4 -> 0.11.5
Date: Wed, 13 Nov 2024 15:57:02 +0000
Message-ID: <347806.c2474025915@nixpkgs.nixlore.dev>
In-Reply-To: <347806@nixpkgs.nixlore.dev>
References: <347806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347806#issuecomment-2474025915
X-GitHub-Login: PoSayDone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does anyone have any problems with libEGL.so? After upgrading to version 0.11.5, this problem appeared.

Workaround:
```
export LD_LIBRARY_PATH=$(nix build --print-out-paths --no-link nixpkgs#libGL)/lib
```
This problem is not encountered with other electron applications.

  Logs```
[2426014:1113/205219.608182:ERROR:angle_platform_impl.cc(44)] Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426014:1113/205219.608448:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426014:1113/205219.608499:ERROR:gl_display.cc(786)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[2426014:1113/205219.608645:ERROR:angle_platform_impl.cc(44)] Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426014:1113/205219.608694:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426014:1113/205219.608730:ERROR:gl_display.cc(786)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[2426014:1113/205219.608765:ERROR:gl_display.cc(820)] Initialization of all EGL display types failed.
[2426014:1113/205219.608807:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[2426014:1113/205219.611660:ERROR:angle_platform_impl.cc(44)] Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426014:1113/205219.611761:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426014:1113/205219.611802:ERROR:gl_display.cc(786)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[2426014:1113/205219.611884:ERROR:angle_platform_impl.cc(44)] Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426014:1113/205219.611927:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426014:1113/205219.611960:ERROR:gl_display.cc(786)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[2426014:1113/205219.611994:ERROR:gl_display.cc(820)] Initialization of all EGL display types failed.
[2426014:1113/205219.612026:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[2426014:1113/205219.613603:ERROR:viz_main_impl.cc(198)] Exiting GPU process due to errors during initialization
[11/13/2024, 8:52:20 PM]:[INFO] - [wm] already signed in?,true
[2426062:1113/205220.051317:ERROR:angle_platform_impl.cc(44)] Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426062:1113/205220.051590:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426062:1113/205220.051712:ERROR:gl_display.cc(786)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[2426062:1113/205220.051935:ERROR:angle_platform_impl.cc(44)] Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426062:1113/205220.051983:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426062:1113/205220.052019:ERROR:gl_display.cc(786)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[2426062:1113/205220.052053:ERROR:gl_display.cc(820)] Initialization of all EGL display types failed.
[2426062:1113/205220.052094:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[2426062:1113/205220.054697:ERROR:angle_platform_impl.cc(44)] Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426062:1113/205220.054789:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426062:1113/205220.054827:ERROR:gl_display.cc(786)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[2426062:1113/205220.054899:ERROR:angle_platform_impl.cc(44)] Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426062:1113/205220.054939:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426062:1113/205220.054971:ERROR:gl_display.cc(786)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[2426062:1113/205220.055003:ERROR:gl_display.cc(820)] Initialization of all EGL display types failed.
[2426062:1113/205220.055036:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[2426062:1113/205220.056648:ERROR:viz_main_impl.cc(198)] Exiting GPU process due to errors during initialization
[2426076:1113/205220.125152:ERROR:angle_platform_impl.cc(44)] Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426076:1113/205220.125299:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426076:1113/205220.125343:ERROR:gl_display.cc(786)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[2426076:1113/205220.125453:ERROR:angle_platform_impl.cc(44)] Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426076:1113/205220.125491:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426076:1113/205220.125522:ERROR:gl_display.cc(786)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[2426076:1113/205220.125549:ERROR:gl_display.cc(820)] Initialization of all EGL display types failed.
[2426076:1113/205220.125579:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[2426076:1113/205220.127576:ERROR:angle_platform_impl.cc(44)] Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426076:1113/205220.127640:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426076:1113/205220.127667:ERROR:gl_display.cc(786)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[2426076:1113/205220.127723:ERROR:angle_platform_impl.cc(44)] Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1086 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such fil
e or directory
[2426076:1113/205220.127752:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2426076:1113/205220.127777:ERROR:gl_display.cc(786)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[2426076:1113/205220.127801:ERROR:gl_display.cc(820)] Initialization of all EGL display types failed.
[2426076:1113/205220.127824:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[2426076:1113/205220.129229:ERROR:viz_main_impl.cc(198)] Exiting GPU process due to errors during initialization
[2426043:1113/205220.205801:ERROR:command_buffer_proxy_impl.cc(131)] ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer.
[2426036:1113/205220.206254:ERROR:command_buffer_proxy_impl.cc(131)] ContextResult::kTransientFailure: Failed to send GpuControl.CreateCommandBuffer.
```
