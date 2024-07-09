From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mysql-workbench: pin to python311
Date: Tue, 09 Jul 2024 13:58:07 +0000
Message-ID: <325851.patch.85994d0579f4@nixpkgs.nixlore.dev>
In-Reply-To: <325851@nixpkgs.nixlore.dev>
References: <325851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325851/commits/85994d0579f441c32c50d27d89bd2218faab251f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

token.h removed in python 3.12
---
 pkgs/applications/misc/mysql-workbench/default.nix | 2 ++
 pkgs/top-level/all-packages.nix                    | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/mysql-workbench/default.nix b/pkgs/applications/misc/mysql-workbench/default.nix
index caecc46d5432..95c32d1b3152 100644
--- a/pkgs/applications/misc/mysql-workbench/default.nix
+++ b/pkgs/applications/misc/mysql-workbench/default.nix
@@ -148,6 +148,8 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE = toString ([
     # error: 'OGRErr OGRSpatialReference::importFromWkt(char**)' is deprecated
     "-Wno-error=deprecated-declarations"
+    # error: missing initializer for member '_typeobject::tp_watched'
+    "-Wno-error=missing-field-initializers"
   ] ++ lib.optionals stdenv.isAarch64 [
     # error: narrowing conversion of '-1' from 'int' to 'char'
     "-Wno-error=narrowing"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d48e0156367b..872971364918 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39429,6 +39429,7 @@ with pkgs;
     };
     mysql = mysql;
     pcre = pcre-cpp;
+    python3 = python311;
   });
 
   r128gain = callPackage ../applications/audio/r128gain { };
