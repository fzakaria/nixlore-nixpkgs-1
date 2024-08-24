From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! apt fix
Date: Sat, 24 Aug 2024 16:45:19 +0000
Message-ID: <337048.patch.34dbd5378138@nixpkgs.nixlore.dev>
In-Reply-To: <337048@nixpkgs.nixlore.dev>
References: <337048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337048/commits/34dbd5378138039a0bd12cfd7689c08a74d49e8d
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/apt/default.nix | 4 ++--
 pkgs/top-level/python-packages.nix              | 4 +---
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/apt/default.nix b/pkgs/development/python-modules/apt/default.nix
index d4d51af3d593..47f74d8e05b9 100644
--- a/pkgs/development/python-modules/apt/default.nix
+++ b/pkgs/development/python-modules/apt/default.nix
@@ -4,7 +4,7 @@
   setuptools,
   wheel,
   fetchFromGitLab,
-  apt,
+  pkgs,
   dpkg,
 }:
 
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   ];
 
   buildInputs = [
-    apt
+    pkgs.apt
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e3eb69dce11d..6a7f30c9075a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -719,9 +719,7 @@ self: super: with self; {
 
   apsw = callPackage ../development/python-modules/apsw { };
 
-  apt = callPackage ../development/python-modules/apt {
-     apt = pkgs.apt;
-  };
+  apt = callPackage ../development/python-modules/apt { };
 
   apycula = callPackage ../development/python-modules/apycula { };
 
