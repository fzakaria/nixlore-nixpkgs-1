From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shortcat: refactor into FOD
Date: Wed, 20 Dec 2023 23:51:17 +0000
Message-ID: <275747.patch.8e2c4d7392ce@nixpkgs.nixlore.dev>
In-Reply-To: <275747@nixpkgs.nixlore.dev>
References: <275747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275747/commits/8e2c4d7392ce87d6360a89082b3947773fc18dde
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No cache savings though, considering it is unfree
---
 pkgs/os-specific/darwin/shortcat/default.nix | 21 +++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/os-specific/darwin/shortcat/default.nix b/pkgs/os-specific/darwin/shortcat/default.nix
index dcf32a4fd9e3..befedf0a04c5 100644
--- a/pkgs/os-specific/darwin/shortcat/default.nix
+++ b/pkgs/os-specific/darwin/shortcat/default.nix
@@ -1,21 +1,18 @@
-{ lib, stdenv, fetchurl, unzip, ... }:
+{ lib, fetchzip }:
 
-stdenv.mkDerivation rec {
+fetchzip rec {
   pname = "shortcat";
   version = "0.11.0";
 
-  src = fetchurl {
-    url = "https://files.shortcat.app/releases/v${version}/Shortcat.zip";
-    sha256 = "sha256-P8NQy9odWOD8wRHBTmaNH7OCXXvgQsMiI169KfsAABU=";
-  };
-
-  sourceRoot = "Shortcat.app";
+  url = "https://files.shortcat.app/releases/v${version}/Shortcat.zip";
+  hash = "sha256-lEX+6/2EHKWf4GdsZj6vLRGAxbJUAuge8zCPSc/13rQ=";
 
-  nativeBuildInputs = [ unzip ];
+  stripRoot = false;
 
-  installPhase = ''
-    mkdir -p $out/Applications/Shortcat.app
-    cp -R . $out/Applications/Shortcat.app
+  postFetch = ''
+    shopt -s extglob
+    mkdir $out/Applications
+    mv $out/!(Applications) $out/Applications
   '';
 
   meta = with lib; {
