From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lief: nixfmt
Date: Thu, 20 Mar 2025 05:34:19 +0000
Message-ID: <391478.patch.bb1a701b72da@nixpkgs.nixlore.dev>
In-Reply-To: <391478@nixpkgs.nixlore.dev>
References: <391478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391478/commits/bb1a701b72daccdb52e9fbbf97f817eaedd0a8eb
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/lief/default.nix | 30 ++++++++++++++-------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/lief/default.nix b/pkgs/development/libraries/lief/default.nix
index 35256b17e939..ab1786cef936 100644
--- a/pkgs/development/libraries/lief/default.nix
+++ b/pkgs/development/libraries/lief/default.nix
@@ -1,13 +1,19 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, python
-, cmake
-, ninja
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  python,
+  cmake,
+  ninja,
 }:
 
 let
-  pyEnv = python.withPackages (ps: [ ps.setuptools ps.tomli ps.pip ps.setuptools ]);
+  pyEnv = python.withPackages (ps: [
+    ps.setuptools
+    ps.tomli
+    ps.pip
+    ps.setuptools
+  ]);
 in
 stdenv.mkDerivation rec {
   pname = "lief";
@@ -20,7 +26,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-3rLnT/zs7YrAYNc8I2EJevl98LHGcXFf7bVlJJfxqRc=";
   };
 
-  outputs = [ "out" "py" ];
+  outputs = [
+    "out"
+    "py"
+  ];
 
   nativeBuildInputs = [
     cmake
@@ -55,6 +64,9 @@ stdenv.mkDerivation rec {
     homepage = "https://lief.quarkslab.com/";
     license = [ licenses.asl20 ];
     platforms = with platforms; linux ++ darwin;
-    maintainers = with maintainers; [ lassulus genericnerdyusername ];
+    maintainers = with maintainers; [
+      lassulus
+      genericnerdyusername
+    ];
   };
 }
