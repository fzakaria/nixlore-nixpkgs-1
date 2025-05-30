From: "Vinicius Provenzano" <vinicius@provenzano.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] (filebot)(refactor)(native libmediainfo fix)
Date: Fri, 30 May 2025 17:12:30 +0000
Message-ID: <412423.patch.448e08fab9ea@nixpkgs.nixlore.dev>
In-Reply-To: <412423@nixpkgs.nixlore.dev>
References: <412423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412423/commits/448e08fab9ea5347ee94671ede27fa1a49c50279
X-GitHub-Login: nodupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filebot/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/filebot/package.nix b/pkgs/by-name/fi/filebot/package.nix
index d8bd15e46900..f162820ebe3f 100644
--- a/pkgs/by-name/fi/filebot/package.nix
+++ b/pkgs/by-name/fi/filebot/package.nix
@@ -1,4 +1,4 @@
-{ system, lib, stdenv, fetchurl, coreutils, openjdk17, makeWrapper
+{ lib, stdenv, fetchurl, coreutils, openjdk17, makeWrapper
 , autoPatchelfHook, zlib, libzen, libmediainfo, curlWithGnuTls, libmms, glib
 , genericUpdater, writeShellScript, }:
 
@@ -8,6 +8,7 @@ let
       "https://search.maven.org/remotecontent?filepath=com/googlecode/lanterna/lanterna/3.1.1/lanterna-3.1.1.jar";
     hash = "sha256-7zxCeXYW5v9ritnvkwRpPKdgSptCmkT3HJOaNgQHUmQ=";
   };
+  system = stdenv.hostPlatform.system;
 in stdenv.mkDerivation (finalAttrs: {
   pname = "filebot";
   version = "5.1.7";
