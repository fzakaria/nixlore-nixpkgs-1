From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] electron: Add libnotify, pipewire, and several other runtime dependencies to RPATH; fixes desktop notifications and screenshare
Date: Tue, 16 Apr 2024 11:27:17 +0000
Message-ID: <303590.c2058862146@nixpkgs.nixlore.dev>
In-Reply-To: <303590@nixpkgs.nixlore.dev>
References: <303590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303590#issuecomment-2058862146
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmarx I built `element-desktop` and `electron` with this PR's branch checked out and notifications and screen sharing works in my test (sway / wayland). :+1: 

EDIT:

I did however see some new errors regarding `dlopen` for `libEGL.so.1` that are not present before this PR:
```
[2056443:0416/131952.226593:ERROR:angle_platform_impl.cc(44)] Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
ERR: Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2056443:0416/131952.226724:ERROR:gl_display.cc(515)] EGL Driver message (Critical) eglInitialize: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
[2056443:0416/131952.226762:ERROR:gl_display.cc(786)] eglInitialize OpenGL failed with error EGL_NOT_INITIALIZED, trying next display type
[2056443:0416/131952.226848:ERROR:angle_platform_impl.cc(44)] Display.cpp:1052 (initialize): ANGLE Display::initialize error 12289: Could not dlopen native EGL: libEGL.so.1: cannot open shared object file: No such file or directory
```

EDIT2: Looks like somehow we wipe out [this chromium postFixup](https://github.com/NixOS/nixpkgs/blob/f66faca8f4fbff1feed546ac7f227b0c15907e92/pkgs/applications/networking/browsers/chromium/common.nix#L480) that modifies `rpath`.
