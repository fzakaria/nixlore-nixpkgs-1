From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/30] guile-goblins: refactor
Date: Fri, 04 Oct 2024 16:38:25 +0000
Message-ID: <346464.patch.105cfd78fd85@nixpkgs.nixlore.dev>
In-Reply-To: <346464@nixpkgs.nixlore.dev>
References: <346464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346464/commits/105cfd78fd8509b8d6f451fd225b6ffcce9dd0ed
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-goblins/package.nix | 32 +++++++++++++++--------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gu/guile-goblins/package.nix b/pkgs/by-name/gu/guile-goblins/package.nix
index f34d5878f8ab..50168628b895 100644
--- a/pkgs/by-name/gu/guile-goblins/package.nix
+++ b/pkgs/by-name/gu/guile-goblins/package.nix
@@ -1,12 +1,13 @@
-{ lib
-, stdenv
-, fetchurl
-, guile
-, guile-fibers
-, guile-gcrypt
-, guile-gnutls
-, texinfo
-, pkg-config
+{
+  lib,
+  stdenv,
+  fetchurl,
+  guile,
+  guile-fibers,
+  guile-gcrypt,
+  guile-gnutls,
+  texinfo,
+  pkg-config,
 }:
 stdenv.mkDerivation rec {
   pname = "guile-goblins";
@@ -18,8 +19,17 @@ stdenv.mkDerivation rec {
   };
 
   strictDeps = true;
-  nativeBuildInputs = [ guile pkg-config texinfo ];
-  buildInputs = [ guile guile-fibers guile-gcrypt guile-gnutls ];
+  nativeBuildInputs = [
+    guile
+    pkg-config
+    texinfo
+  ];
+  buildInputs = [
+    guile
+    guile-fibers
+    guile-gcrypt
+    guile-gnutls
+  ];
   makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
 
   # tests hang on darwin, and fail randomly on aarch64-linux on ofborg
