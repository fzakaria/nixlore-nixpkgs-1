From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazarr: fix unpackPhase error
Date: Sun, 06 Oct 2024 23:55:12 +0000
Message-ID: <317780.c2395657889@nixpkgs.nixlore.dev>
In-Reply-To: <317780@nixpkgs.nixlore.dev>
References: <317780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317780#issuecomment-2395657889
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tested on linux and darwin

```patch
diff --git a/pkgs/servers/bazarr/default.nix b/pkgs/servers/bazarr/default.nix
index 662340a74763..0dab1ae78260 100644
--- a/pkgs/servers/bazarr/default.nix
+++ b/pkgs/servers/bazarr/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, makeWrapper, unzip, python3, unar, ffmpeg, nixosTests }:
+{ stdenv, lib, fetchzip, makeWrapper, unzip, python3, unar, ffmpeg, nixosTests }:

 let
   runtimeProgDeps = [
@@ -10,17 +10,12 @@ stdenv.mkDerivation rec {
   pname = "bazarr";
   version = "1.4.2";

-  sourceRoot = ".";
-
-  src = fetchurl {
+  src = fetchzip {
     url = "https://github.com/morpheus65535/bazarr/releases/download/v${version}/bazarr.zip";
-    sha256 = "sha256-1OqbCyQmA33ZvyCE11ZSyVwEgyym0Y0EX6qx3g71lnQ=";
+    hash = "sha256-g9uFXAubSBYRUh6YspEYi84lk780TDc54wny7dEwCqY";
+    stripRoot = false;
   };

-  unpackPhase = ''
-   unzip -o $src
-  '';
-
   nativeBuildInputs = [ unzip makeWrapper ];

   buildInputs = [
```
