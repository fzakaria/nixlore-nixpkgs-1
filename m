From: "Malzoro" <bitbunny@skiff.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fixed package structure
Date: Fri, 26 Jul 2024 08:49:30 +0000
Message-ID: <330121.patch.283b20e6ec16@nixpkgs.nixlore.dev>
In-Reply-To: <330121@nixpkgs.nixlore.dev>
References: <330121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330121/commits/283b20e6ec16fcb2d86cda84917e7e0e57285904
X-GitHub-Login: algoatson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shellstorm-qt/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sh/shellstorm-qt/package.nix b/pkgs/by-name/sh/shellstorm-qt/package.nix
index a54f37935fe4..9cd502d2bfbb 100644
--- a/pkgs/by-name/sh/shellstorm-qt/package.nix
+++ b/pkgs/by-name/sh/shellstorm-qt/package.nix
@@ -1,4 +1,9 @@
-{ stdenv, fetchFromGitHub, cmake, qt6 }:
+{
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+}:
 
 stdenv.mkDerivation {
   pname = "shellstorm-qt";
@@ -7,19 +12,24 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "algoatson";
     repo = "shellstorm-qt";
-    rev =
-      "b8bc420773fa08caa7846b75fb388b9fae6cd8ec"; # or another commit, tag, or branch
+    rev = "b8bc420773fa08caa7846b75fb388b9fae6cd8ec"; # or another commit, tag, or branch
     sha256 = "sha256-KbdqGVqOz8CLPBOGiC5qsOpLW4Rzoalnsl0l55afJ7s";
   };
 
-  buildInputs = [ qt6.qtbase qt6.full ];
+  buildInputs = [
+    qt6.qtbase
+    qt6.full
+  ];
 
   configurePhase = ''
     cd src
     cmake .
   '';
 
-  nativeBuildInputs = [ cmake qt6.wrapQtAppsHook ];
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+  ];
 
   buildPhase = ''
     cmake --build . --config Release
