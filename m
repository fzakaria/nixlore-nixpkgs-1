From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pg_top: nixfmt
Date: Sun, 24 Nov 2024 11:30:21 +0000
Message-ID: <358676.patch.e36b87dce3d8@nixpkgs.nixlore.dev>
In-Reply-To: <358676@nixpkgs.nixlore.dev>
References: <358676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358676/commits/e36b87dce3d8e49c41c21613ae73b05b2b4b1f85
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pg/pg_top/package.nix | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pg/pg_top/package.nix b/pkgs/by-name/pg/pg_top/package.nix
index c3695574116a..14327c00c602 100644
--- a/pkgs/by-name/pg/pg_top/package.nix
+++ b/pkgs/by-name/pg/pg_top/package.nix
@@ -1,4 +1,13 @@
-{ lib, stdenv, fetchurl, ncurses, postgresql, cmake, libelf, libbsd }:
+{
+  cmake,
+  fetchurl,
+  lib,
+  libbsd,
+  libelf,
+  ncurses,
+  postgresql,
+  stdenv,
+}:
 
 stdenv.mkDerivation rec {
   pname = "pg_top";
@@ -9,7 +18,12 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-WdSiQURJgtBCYoS/maImppcyM8wzUIJzLWmiSZPlx1Q=";
   };
 
-  buildInputs = [ libbsd libelf ncurses postgresql ];
+  buildInputs = [
+    libbsd
+    libelf
+    ncurses
+    postgresql
+  ];
 
   nativeBuildInputs = [ cmake ];
 
