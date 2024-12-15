From: =?utf-8?q?=E0=B9=82=E0=B8=97=E0=B8=AA=E0=B8=95=E0=B8=B1=E0=B8=A5?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] biboumi: add optional libraries (including PostgreSQL)
Date: Sun, 15 Dec 2024 11:41:50 +0000
Message-ID: <365342.patch.fdbfc8232d79@nixpkgs.nixlore.dev>
In-Reply-To: <365342@nixpkgs.nixlore.dev>
References: <365342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365342/commits/fdbfc8232d795a2aa1e8bce5695c41b504561ec1
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of these libraries are entirely optional (but recommended)
according to the documentation. PostgreSQL support wasn’t even added to
Nixpkgs despite technically the NixOS module allowing it.

Note that Botan2, I was not able to get the GCrypt fallback to work
---
 pkgs/by-name/bi/biboumi/package.nix | 37 +++++++++++++++++++----------
 1 file changed, 24 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/bi/biboumi/package.nix b/pkgs/by-name/bi/biboumi/package.nix
index 2228ae64ac1e..cdcd493aa2f5 100644
--- a/pkgs/by-name/bi/biboumi/package.nix
+++ b/pkgs/by-name/bi/biboumi/package.nix
@@ -6,16 +6,25 @@
   cmake,
   libuuid,
   expat,
-  sqlite,
-  libidn,
   libiconv,
   botan2,
   systemd,
   pkg-config,
-  udns,
   python3Packages,
+  withIDN ? true,
+  libidn,
+  withPostgreSQL ? false,
+  postgresql,
+  withSQLite ? true,
+  sqlite,
+  withUDNS ? true,
+  udns,
 }:
 
+assert lib.assertMsg (
+  withPostgreSQL || withSQLite
+) "At least one Biboumi database provider required";
+
 let
   louiz_catch = fetchgit {
     url = "https://lab.louiz.org/louiz/Catch.git";
@@ -39,16 +48,18 @@ stdenv.mkDerivation rec {
     pkg-config
     python3Packages.sphinx
   ];
-  buildInputs = [
-    libuuid
-    expat
-    sqlite
-    libiconv
-    libidn
-    botan2
-    systemd
-    udns
-  ];
+  buildInputs =
+    [
+      libuuid
+      expat
+      libiconv
+      systemd
+      botan2
+    ]
+    ++ lib.optional withIDN libidn
+    ++ lib.optional withPostgreSQL postgresql
+    ++ lib.optional withSQLite sqlite
+    ++ lib.optional withUDNS udns;
 
   buildFlags = [
     "all"
