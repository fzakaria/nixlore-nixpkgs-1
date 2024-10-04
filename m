From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/30] guile-ssh: refactor
Date: Fri, 04 Oct 2024 16:38:40 +0000
Message-ID: <346464.patch.d02faf7886d0@nixpkgs.nixlore.dev>
In-Reply-To: <346464@nixpkgs.nixlore.dev>
References: <346464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346464/commits/d02faf7886d0178635c582b41580e5bee6cd340a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-ssh/package.nix | 34 +++++++++++++--------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/gu/guile-ssh/package.nix b/pkgs/by-name/gu/guile-ssh/package.nix
index 5fca74a79462..57f37daa05b1 100644
--- a/pkgs/by-name/gu/guile-ssh/package.nix
+++ b/pkgs/by-name/gu/guile-ssh/package.nix
@@ -1,13 +1,14 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
-, guile
-, libssh
-, autoreconfHook
-, pkg-config
-, texinfo
-, which
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  guile,
+  libssh,
+  autoreconfHook,
+  pkg-config,
+  texinfo,
+  which,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -39,13 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
     which
   ];
 
-  buildInputs = [
-    guile
-  ];
+  buildInputs = [ guile ];
 
-  propagatedBuildInputs = [
-    libssh
-  ];
+  propagatedBuildInputs = [ libssh ];
 
   enableParallelBuilding = true;
 
@@ -61,7 +58,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Bindings to Libssh for GNU Guile";
     homepage = "https://github.com/artyom-poptsov/guile-ssh";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ ethancedwards8 foo-dogsquared ];
+    maintainers = with maintainers; [
+      ethancedwards8
+      foo-dogsquared
+    ];
     platforms = guile.meta.platforms;
   };
 })
