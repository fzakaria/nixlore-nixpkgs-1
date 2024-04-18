From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaca: 2.3.0 -> 2.4.6
Date: Thu, 18 Apr 2024 00:00:34 +0000
Message-ID: <268946.r2007569357@nixpkgs.nixlore.dev>
In-Reply-To: <268946@nixpkgs.nixlore.dev>
References: <268946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268946#pullrequestreview-2007569357
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git a/pkgs/applications/graphics/flaca/default.nix b/pkgs/applications/graphics/flaca/default.nix
index b2fc245f2b8a..99e2694d1001 100644
--- a/pkgs/applications/graphics/flaca/default.nix
+++ b/pkgs/applications/graphics/flaca/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitHub, rustPlatform, fetchurl, runCommand }:
+{ lib, fetchFromGitHub, rustPlatform, fetchurl, runCommand, lndir }:
 
 rustPlatform.buildRustPackage rec {
   pname = "flaca";
@@ -17,13 +17,13 @@ rustPlatform.buildRustPackage rec {
         hash = "sha256-xAjpw71HgS6fILg5zNuc43s0fIqYcoUMMbCH65xrlww=";
       };
     in
-    runCommand "source" { } ''
-      cp -R ${source} $out
-      chmod +w $out
-      cp ${lockFile} $out/Cargo.lock
+    runCommand "source-with-lock" { nativeBuildInputs = [ lndir ]; } ''
+      mkdir -p $out
+      ln -s ${lockFile} $out/Cargo.lock
+      lndir -silent ${source} $out
     '';
 
-  cargoHash = "sha256-z6hw5xUcEakAzoT2ZUD/+PDCTCWkZqfPCiIZQQ7Ul54=";
+  cargoHash = "sha256-w+PeuH6VFIu3iH5EXF6gEwyYoGeqXX0yd5jJs2NqisQ=";
 
   meta = with lib; {
     description = "A CLI tool to losslessly compress JPEG and PNG images";
```
