From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitkraken: commit graph not rendered
Date: Tue, 05 Dec 2023 12:44:14 +0000
Message-ID: <267434.c1840723864@nixpkgs.nixlore.dev>
In-Reply-To: <267434@nixpkgs.nixlore.dev>
References: <267434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267434#issuecomment-1840723864
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you maybe try with the https://github.com/NixOS/nixpkgs/pull/272139 ?

Sure! :) 

```bash
$ NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:nicolas-goudry/nixpkgs/gitkraken-update#gitkraken
[179043:1205/134101.849707:ERROR:angle_platform_impl.cc(43)] Display.cpp:1004 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1004 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[179043:1205/134101.850031:ERROR:gl_display.cc(508)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[179043:1205/134101.850088:ERROR:gl_display.cc(920)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[179043:1205/134101.850529:ERROR:angle_platform_impl.cc(43)] Display.cpp:1004 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1004 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[179043:1205/134101.850621:ERROR:gl_display.cc(508)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[179043:1205/134101.850662:ERROR:gl_display.cc(920)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[179043:1205/134101.850721:ERROR:gl_ozone_egl.cc(23)] GLDisplayEGL::Initialize failed.
[179043:1205/134101.876991:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
[179244:1205/134110.128923:ERROR:angle_platform_impl.cc(43)] Display.cpp:1004 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1004 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[179244:1205/134110.129529:ERROR:gl_display.cc(508)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[179244:1205/134110.129599:ERROR:gl_display.cc(920)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[179244:1205/134110.129943:ERROR:angle_platform_impl.cc(43)] Display.cpp:1004 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1004 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[179244:1205/134110.130035:ERROR:gl_display.cc(508)] EGL Driver message (Critical) eglInitialize: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
[179244:1205/134110.130074:ERROR:gl_display.cc(920)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[179244:1205/134110.130110:ERROR:gl_ozone_egl.cc(23)] GLDisplayEGL::Initialize failed.
[179244:1205/134110.156738:ERROR:viz_main_impl.cc(186)] Exiting GPU process due to errors during initialization
ldd: warning: you do not have execution permission for `/nix/store/68148vb5vhv3141vdbhdih1y9q4dwgp8-gitkraken-9.10.0/share/gitkraken/resources/app.asar.unpacked/node_modules/@axosoft/nodegit/build/Release/nodegit-ubuntu-18.node'
(node:168620) [DEP0005] DeprecationWarning: Buffer() is deprecated due to security and usability issues. Please use the Buffer.alloc(), Buffer.allocUnsafe(), or Buffer.from() methods instead.
(Use `gitkraken --trace-deprecation ...` to show where the warning was created)
(node:168620) [DEP0106] DeprecationWarning: crypto.createDecipher is deprecated.
[179300:1205/134111.600397:ERROR:angle_platform_impl.cc(43)] Display.cpp:1004 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory
```

Same issue, still even when cloning a fresh repo. The most fishy looking message seems to be `ERR: Display.cpp:1004 (initialize): ANGLE Display::initialize error 12289: Could not dlopen libGL.so.1: libGL.so.1: cannot open shared object file: No such file or directory`. Maybe some patchelf forcing libGL into the rpath could help? I'm just speculating, though :smile: 

UPDATE: Adding libGL to the rpath resolves the issue with errors regarding missing libGL (something, at least) but changes nothing with respect to rendering the commit graph.
