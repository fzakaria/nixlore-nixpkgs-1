From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] faiss, python312Packages.faiss: remove useless wheel from build-system
Date: Thu, 10 Oct 2024 13:23:34 +0000
Message-ID: <347735.patch.44d92674c600@nixpkgs.nixlore.dev>
In-Reply-To: <347735@nixpkgs.nixlore.dev>
References: <347735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347735/commits/44d92674c60015b50f3be8f8201fedfd60f52c2a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/faiss/default.nix | 1 -
 pkgs/development/python-modules/faiss/default.nix         | 2 --
 2 files changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
index b5c0f5451c23..073e98bb4355 100644
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ b/pkgs/development/libraries/science/math/faiss/default.nix
@@ -63,7 +63,6 @@ stdenv.mkDerivation {
       pythonPackages.python
       pythonPackages.setuptools
       pythonPackages.pip
-      pythonPackages.wheel
     ];
 
   buildInputs =
diff --git a/pkgs/development/python-modules/faiss/default.nix b/pkgs/development/python-modules/faiss/default.nix
index f6eee8cc5e32..39e34a1879e8 100644
--- a/pkgs/development/python-modules/faiss/default.nix
+++ b/pkgs/development/python-modules/faiss/default.nix
@@ -7,7 +7,6 @@
   packaging,
   setuptools,
   pip,
-  wheel,
 }:
 
 buildPythonPackage {
@@ -24,7 +23,6 @@ buildPythonPackage {
   build-system = [
     setuptools
     pip
-    wheel
   ];
 
   dependencies = [
