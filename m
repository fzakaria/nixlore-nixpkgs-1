From: "Rasmus Rendal" <rasmus@rend.al>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alliance: Switch to GitHub repository, update to 2025
Date: Fri, 09 May 2025 17:59:48 +0000
Message-ID: <405665.patch.c443bc6620f5@nixpkgs.nixlore.dev>
In-Reply-To: <405665@nixpkgs.nixlore.dev>
References: <405665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405665/commits/c443bc6620f55a4c797b4cd5bbe1facdf7136e59
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the source repository referenced by their website described in meta.
Also, remove some flags that have become unnecessary, add a new one that has
---
 pkgs/by-name/al/alliance/package.nix | 33 +++++++++++++---------------
 1 file changed, 15 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/al/alliance/package.nix b/pkgs/by-name/al/alliance/package.nix
index 726c25a932e9..1b6ab31d2318 100644
--- a/pkgs/by-name/al/alliance/package.nix
+++ b/pkgs/by-name/al/alliance/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitLab,
+  fetchFromGitHub,
   xorgproto,
   motif,
   libX11,
@@ -16,17 +16,18 @@
 
 stdenv.mkDerivation {
   pname = "alliance";
-  version = "unstable-2022-01-13";
+  version = "unstable-2025-02-24";
 
-  src = fetchFromGitLab {
-    domain = "gitlab.lip6.fr";
-    owner = "vlsi-eda";
-    repo = "alliance";
-    rev = "ebece102e15c110fc79f1da50524c68fd9523f0c";
-    hash = "sha256-NGtE3ZmN9LrgXG4NIKrp7dFRVzrKMoudlPUtYYKrZjY=";
-  };
-
-  prePatch = "cd alliance/src";
+  src =
+    let
+      src = fetchFromGitHub {
+        owner = "lip6";
+        repo = "alliance";
+        rev = "a8502d32df0a4ad1bd29ab784c4332319669ecd2";
+        hash = "sha256-b2uaYZEzHMB3qCMRVANNnjTxr6OYb1Unswxjq5knYzM=";
+      };
+    in
+    "${src}/alliance/src";
 
   nativeBuildInputs = [
     libtool
@@ -43,17 +44,13 @@ stdenv.mkDerivation {
     bison
   ];
 
-  # Disable parallel build, errors:
-  #  ./pat_decl_y.y:736:5: error: expected '=', ...
-  enableParallelBuilding = false;
-
-  ALLIANCE_TOP = placeholder "out";
-
   configureFlags = [
-    "--prefix=${placeholder "out"}"
     "--enable-alc-shared"
   ];
 
+  # To avoid compiler error in LoadDataBase.c:366:27
+  env.NIX_CFLAGS_COMPILE = "-Wno-incompatible-pointer-types";
+
   postPatch = ''
     # texlive for docs seems extreme
     substituteInPlace autostuff \
