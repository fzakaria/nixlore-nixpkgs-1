From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] migrate: format with nixfmt
Date: Thu, 02 May 2024 10:39:12 +0000
Message-ID: <308490.patch.77dc1504a277@nixpkgs.nixlore.dev>
In-Reply-To: <308490@nixpkgs.nixlore.dev>
References: <308490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308490/commits/77dc1504a277b3bcd28e5870bfe9583e1839fc48
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/migrate/default.nix       | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/biology/migrate/default.nix b/pkgs/applications/science/biology/migrate/default.nix
index 31e4eb2fcb42..88e659a96d3d 100644
--- a/pkgs/applications/science/biology/migrate/default.nix
+++ b/pkgs/applications/science/biology/migrate/default.nix
@@ -1,4 +1,11 @@
-{ stdenv, lib, gccStdenv, fetchurl, zlib, mpi }:
+{
+  stdenv,
+  lib,
+  gccStdenv,
+  fetchurl,
+  zlib,
+  mpi,
+}:
 
 gccStdenv.mkDerivation rec {
   version = "3.7.2";
@@ -9,9 +16,15 @@ gccStdenv.mkDerivation rec {
     sha256 = "1p2364ffjc56i82snzvjpy6pkf6wvqwvlvlqxliscx2c303fxs8v";
   };
 
-  buildInputs = [ zlib mpi ];
+  buildInputs = [
+    zlib
+    mpi
+  ];
   setSourceRoot = "sourceRoot=$(echo */src)";
-  buildFlags = [ "thread" "mpis" ];
+  buildFlags = [
+    "thread"
+    "mpis"
+  ];
   preInstall = "mkdir -p $out/man/man1";
 
   meta = with lib; {
