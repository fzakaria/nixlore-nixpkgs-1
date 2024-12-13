From: "NewDawn0" <newdawn.v0.0+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] Change name to pname & version
Date: Fri, 13 Dec 2024 17:37:45 +0000
Message-ID: <364975.patch.6169c3427ef0@nixpkgs.nixlore.dev>
In-Reply-To: <364975@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975/commits/6169c3427ef02aa471709ea164a506ca87d666b7
X-GitHub-Login: NewDawn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dirstack/package.nix | 10 ++++------
 pkgs/by-name/no/note/package.nix     |  3 +--
 pkgs/by-name/sh/shredder/package.nix |  3 ++-
 pkgs/by-name/vo/vocab/package.nix    |  2 +-
 4 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/di/dirstack/package.nix b/pkgs/by-name/di/dirstack/package.nix
index 22fe3c928be1..9c23a6a21e17 100644
--- a/pkgs/by-name/di/dirstack/package.nix
+++ b/pkgs/by-name/di/dirstack/package.nix
@@ -14,6 +14,7 @@ let
   };
   meta = with lib; {
     description = "A cd quicklist";
+  version = "1.0.0";
   meta = {
     description = "A fast directory navigation tool with a quicklist";
     longDescription = ''
@@ -26,18 +27,15 @@ let
     platforms = lib.platforms.all;
   };
   pkg = rustPlatform.buildRustPackage {
-    inherit meta src;
+    inherit meta version;
     pname = "dirStack";
-    version = "1.0.0";
     propagatedBuildInputs = [ fzf ];
     cargoLock.lockFile = "${src}/Cargo.lock";
   };
 in
 stdenv.mkDerivation {
-  inherit meta;
-  name = "dirStack-wrapped";
-  version = "1.0.0";
-  phases = [ "installPhase" ];
+  inherit meta version;
+  pname = "dirStack-wrapped";
   installPhase = ''
     mkdir -p $out/bin $out/lib
     cp ${pkg}/bin/dirStack $out/bin/
diff --git a/pkgs/by-name/no/note/package.nix b/pkgs/by-name/no/note/package.nix
index c589a4a2621f..a3a7f6eb7d4f 100644
--- a/pkgs/by-name/no/note/package.nix
+++ b/pkgs/by-name/no/note/package.nix
@@ -4,9 +4,8 @@
   lib,
 }:
 buildGoModule {
-  name = "note";
+  pname = "note";
   version = "1.0.0";
-
   src = fetchFromGitHub {
     owner = "NewDawn0";
     repo = "note";
diff --git a/pkgs/by-name/sh/shredder/package.nix b/pkgs/by-name/sh/shredder/package.nix
index 25ffae59813b..84ffd4ac8f0e 100644
--- a/pkgs/by-name/sh/shredder/package.nix
+++ b/pkgs/by-name/sh/shredder/package.nix
@@ -4,7 +4,8 @@
   lib,
 }:
 buildGoModule {
-  name = "shredder";
+  pname = "shredder";
+  version = "1.0.0";
   src = fetchFromGitHub {
     owner = "NewDawn0";
     repo = "shredder";
diff --git a/pkgs/by-name/vo/vocab/package.nix b/pkgs/by-name/vo/vocab/package.nix
index e9946ee85d81..4f2a5bc0df39 100644
--- a/pkgs/by-name/vo/vocab/package.nix
+++ b/pkgs/by-name/vo/vocab/package.nix
@@ -5,7 +5,7 @@
   translate,
 }:
 python3Packages.buildPythonPackage {
-  name = "vocab";
+  pname = "vocab";
   version = "1.0.0";
   propagagedBuildInputs = [ translate ];
   buildInputs = with python3Packages; [ setuptools ];
