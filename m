From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.nanobind: cleanup
Date: Wed, 23 Apr 2025 18:07:54 +0000
Message-ID: <401189.patch.e69b780ddd91@nixpkgs.nixlore.dev>
In-Reply-To: <401189@nixpkgs.nixlore.dev>
References: <401189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401189/commits/e69b780ddd91f425e196209f5b9fe0d73748eaa1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nanobind/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
index b551b797c78e..fb8bd35a91fc 100644
--- a/pkgs/development/python-modules/nanobind/default.nix
+++ b/pkgs/development/python-modules/nanobind/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
 
   # build-system
   cmake,
@@ -34,12 +33,10 @@ buildPythonPackage rec {
     owner = "wjakob";
     repo = "nanobind";
     tag = "v${version}";
-    hash = "sha256-ex5svqDp9XJtiNCxu0249ORL6LbG679U6PvKQaWANmE=";
     fetchSubmodules = true;
+    hash = "sha256-ex5svqDp9XJtiNCxu0249ORL6LbG679U6PvKQaWANmE=";
   };
 
-  disabled = pythonOlder "3.8";
-
   build-system = [
     cmake
     ninja
@@ -68,7 +65,7 @@ buildPythonPackage rec {
       scipy
       torch
     ]
-    ++ lib.optionals (!(builtins.elem stdenv.hostPlatform.system tensorflow-bin.meta.badPlatforms)) [
+    ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform tensorflow-bin) [
       tensorflow-bin
       jax
       jaxlib
