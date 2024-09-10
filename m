From: "SchnozzleCat" <SchnozzleCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenGL GLX extension not supported by display (Steam does not launch) (gpu issues)
Date: Tue, 10 Sep 2024 10:52:44 +0000
Message-ID: <340397.c2340330367@nixpkgs.nixlore.dev>
In-Reply-To: <340397@nixpkgs.nixlore.dev>
References: <340397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340397#issuecomment-2340330367
X-GitHub-Login: SchnozzleCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue under Hyprland using an AMD card, steam gives me the same error regarding the GLX extension.

```
Steam logging initialized: directory: /home/linus/.local/share/Steam/logs

OpenGL GLX extension not supported by display
OpenGL GLX extension not supported by displaysrc/steamUI/spewmanager.cpp (184) : Assertion Failed: Error: OpenGL GLX extension not supported by display
src/steamUI/spewmanager.cpp (184) : Assertion Failed: Error: OpenGL GLX extension not supported by display
09/10 12:50:14 Init: Installing breakpad exception handler for appid(steam)/version(1721173382)/tid(5115)
assert_20240910125014_7.dmp[5387]: Uploading dump (out-of-process)
/tmp/dumps/assert_20240910125014_7.dmp
XRRGetOutputInfo Workaround: initialized with override: 0 real: 0xf6091840
XRRGetCrtcInfo Workaround: initialized with override: 0 real: 0xf6090000
src/vgui2/src/surface_linux.cpp (1954) : glXChooseVisual failed
src/vgui2/src/surface_linux.cpp (1954) : glXChooseVisual failed
src/vgui2/src/surface_linux.cpp (1954) : Fatal assert; application exiting
src/vgui2/src/surface_linux.cpp (1954) : Fatal assert; application exiting
09/10 12:50:14 Init: Installing breakpad exception handler for appid(steam)/version(1721173382)/tid(5115)
assert_20240910125014_11.dmp[5431]: Uploading dump (out-of-process)
/tmp/dumps/assert_20240910125014_11.dmp
```

Edit: This seems to be fixed on master with Mesa 24.2.2, at least steam runs fine for me, as well as ``glxinfo``.
