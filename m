From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: btop
Date: Mon, 15 Jan 2024 16:09:29 +0000
Message-ID: <281158.c1892446976@nixpkgs.nixlore.dev>
In-Reply-To: <281158@nixpkgs.nixlore.dev>
References: <281158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281158#issuecomment-1892446976
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reference to this flag was changed to use the more portable `-ftree-vectorize` earlier this year, but the latest version (1.3.0) also does not build with the latest `nixpkgs` (54b151cf8217aad991137e5decb9c9ebcf3a17ed):
```patch
From fc12d33d84d4e99ed0ecd592b2e03f7d6940ad8d Mon Sep 17 00:00:00 2001
From: Steve Purcell <steve@sanityinc.com>
Date: Mon, 15 Jan 2024 15:47:40 +0000
Subject: [PATCH] btop: 1.2.13 -> 1.3.0

Fixes https://github.com/NixOS/nixpkgs/issues/281158
---
 pkgs/tools/system/btop/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/btop/default.nix b/pkgs/tools/system/btop/default.nix
index 6a51b29d1d1c..56463d6770f0 100644
--- a/pkgs/tools/system/btop/default.nix
+++ b/pkgs/tools/system/btop/default.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "btop";
-  version = "1.2.13";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "aristocratos";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-F/muCjhcnM+VqAn6FlD4lv23OLITrmtnHkFc5zv97yk=";
+    hash = "sha256-QQM2/LO/EHovhj+S+4x3ro/aOVrtuxteVVvYAd6feTk=";
   };
 
   buildInputs = lib.optionals stdenv.isDarwin [
-- 
2.42.0

```
yields the following:
```
90%-> obj/osx/smc.o (16KiB) (00s)

Linking and optimizing binary...
ld: warning: ignoring file obj/btop.o, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x38 0xB4 0x0B 0x00 )
ld: warning: ignoring file obj/btop_config.o, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x78 0xE4 0x09 0x00 )
ld: warning: ignoring file obj/btop_draw.o, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0xD0 0xE1 0x13 0x00 )
ld: warning: ignoring file obj/btop_menu.o, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0xA0 0xF9 0x0B 0x00 )
ld: warning: ignoring file obj/btop_input.o, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x40 0x6C 0x05 0x00 )
ld: warning: ignoring file obj/btop_shared.o, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x2C 0xCB 0x06 0x00 )
ld: warning: ignoring file obj/osx/sensors.o, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x44 0x40 0x00 0x00 )
ld: warning: ignoring file obj/btop_tools.o, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x44 0xAA 0x09 0x00 )
ld: warning: ignoring file obj/osx/smc.o, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x28 0x33 0x00 0x00 )
ld: warning: ignoring file obj/osx/btop_collect.o, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x30 0x1A 0x0A 0x00 )
ld: warning: ignoring file obj/btop_theme.o, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x7C 0x19 0x06 0x00 )
Undefined symbols for architecture arm64:
  "_main", referenced from:
     implicit entry/start for main executable
ld: symbol(s) not found for architecture arm64
clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [Makefile:350: btop] Error 1
error: builder for '/nix/store/qjrrk9s1ix6m58hcf6bx8dwik4migwqd-btop-1.3.0.drv' failed with exit code 2;
       last 10 log lines:
       > ld: warning: ignoring file obj/btop_tools.o, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x44 0xAA 0x09 0x00 )
       > ld: warning: ignoring file obj/osx/smc.o, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x28 0x33 0x00 0x00 )
       > ld: warning: ignoring file obj/osx/btop_collect.o, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x30 0x1A 0x0A 0x00 )
       > ld: warning: ignoring file obj/btop_theme.o, building for macOS-arm64 but attempting to link with file built for unknown-unsupported file format ( 0xDE 0xC0 0x17 0x0B 0x00 0x00 0x00 0x00 0x14 0x00 0x00 0x00 0x7C 0x19 0x06 0x00 )
       > Undefined symbols for architecture arm64:
       >   "_main", referenced from:
       >      implicit entry/start for main executable
       > ld: symbol(s) not found for architecture arm64
       > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       > make: *** [Makefile:350: btop] Error 1
```
