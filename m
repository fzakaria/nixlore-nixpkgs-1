From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mupen64plus: Patch src to remove unused mupen64plus-core headers, erroneously requiring libX11
Date: Sun, 20 Apr 2025 19:49:46 +0000
Message-ID: <400155.r2780319520@nixpkgs.nixlore.dev>
In-Reply-To: <400155@nixpkgs.nixlore.dev>
References: <400155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400155#pullrequestreview-2780319520
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This package doesn't actually use the X11, it's a leftover after SDL1 backend drop. I've opened https://github.com/mupen64plus/mupen64plus-core/pull/1132 to address this. Could you import is as a patch instead?

Proposed diff
```diff
diff --git a/pkgs/by-name/mu/mupen64plus/package.nix b/pkgs/by-name/mu/mupen64plus/package.nix
index 89d055326e77..2d96ce908296 100644
--- a/pkgs/by-name/mu/mupen64plus/package.nix
+++ b/pkgs/by-name/mu/mupen64plus/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   boost,
   dash,
   freetype,
@@ -24,6 +25,16 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-KX4XGAzXanuOqAnRob4smO1cc1LccWllqA3rWYsh4TE=";
   };
 
+  patches = [
+    (fetchpatch {
+      # https://github.com/mupen64plus/mupen64plus-core/pull/1132
+      url = "https://github.com/mupen64plus/mupen64plus-core/pull/1132/commits/d737386a5422f798dcb196bc58a99808a0843317.patch";
+      stripLen = 1;
+      extraPrefix = "source/mupen64plus-core/";
+      hash = "sha256-qH7LVarHAhqdMxqXuAaeLEhL4c2b81W097zYkp26KbY=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     nasm
```
