From: "ksonj" <ksonj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_freecad:_0.21.2_=E2=86=92_1.0?=
Date: Sat, 21 Sep 2024 14:42:13 +0000
Message-ID: <342286.c2365212166@nixpkgs.nixlore.dev>
In-Reply-To: <342286@nixpkgs.nixlore.dev>
References: <342286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342286#issuecomment-2365212166
X-GitHub-Login: ksonj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting one step further with adding `-DINSTALL_TO_SITEPACKAGES=OFF` to `cmakeFlags`. However the build still fails with

```
Broken paths found in a .pc file! /nix/store/agc18s7zjsy4has50h79k18n16lskdnk-freecad-1.0rc1/share/pkgconfig/OndselSolver.pc
The following lines have issues (specifically '//' in paths).
3:libdir=${exec_prefix}//nix/store/agc18s7zjsy4has50h79k18n16lskdnk-freecad-1.0rc1/lib
4:includedir=${prefix}//nix/store/agc18s7zjsy4has50h79k18n16lskdnk-freecad-1.0rc1/include
It is very likely that paths are being joined improperly.
ex: "${prefix}/@CMAKE_INSTALL_LIBDIR@" should be "@CMAKE_INSTALL_FULL_LIBDIR@"
```

The message then points to https://github.com/NixOS/nixpkgs/issues/144170 for further information
