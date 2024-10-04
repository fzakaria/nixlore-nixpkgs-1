From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/30] guile-quickcheck: refactor
Date: Fri, 04 Oct 2024 16:38:34 +0000
Message-ID: <346464.patch.3060f6a766c9@nixpkgs.nixlore.dev>
In-Reply-To: <346464@nixpkgs.nixlore.dev>
References: <346464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346464/commits/3060f6a766c9fc0ec3dbc2bb060fefe784943b11
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-quickcheck/package.nix | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gu/guile-quickcheck/package.nix b/pkgs/by-name/gu/guile-quickcheck/package.nix
index 2c3c0f9c4b9b..2c77b99ca18d 100644
--- a/pkgs/by-name/gu/guile-quickcheck/package.nix
+++ b/pkgs/by-name/gu/guile-quickcheck/package.nix
@@ -1,8 +1,9 @@
-{ stdenv
-, lib
-, fetchurl
-, pkg-config
-, guile
+{
+  stdenv,
+  lib,
+  fetchurl,
+  pkg-config,
+  guile,
 }:
 
 stdenv.mkDerivation rec {
@@ -15,7 +16,10 @@ stdenv.mkDerivation rec {
   };
 
   strictDeps = true;
-  nativeBuildInputs = [ guile pkg-config ];
+  nativeBuildInputs = [
+    guile
+    pkg-config
+  ];
   buildInputs = [ guile ];
 
   doCheck = !stdenv.hostPlatform.isDarwin;
