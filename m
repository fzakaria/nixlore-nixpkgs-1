From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: 5.13.0 -> 5.13.1
Date: Mon, 03 Jun 2024 01:17:48 +0000
Message-ID: <316284.c2144111848@nixpkgs.nixlore.dev>
In-Reply-To: <316284@nixpkgs.nixlore.dev>
References: <316284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316284#issuecomment-2144111848
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed in the command line this output:

ERR: Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2860043:0602/181541.188627:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2860043:0602/181541.188654:ERROR:gl_display.cc(786)] eglInitialize OpenGLES failed with error EGL_NOT_INITIALIZED
[2860043:0602/181541.188680:ERROR:gl_display.cc(820)] Initialization of all EGL display types failed.
[2860043:0602/181541.188706:ERROR:gl_ozone_egl.cc(26)] GLDisplayEGL::Initialize failed.
[2860043:0602/181541.189521:ERROR:viz_main_impl.cc(196)] Exiting GPU process due to errors during initialization

Which adding `libGL` to `buildInputs` has fixed for me. I'm not sure if it's a pressing issue per se, since it's still running for me, more just an FYI.
