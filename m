From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pyvex: build with bitstring 4
Date: Sat, 12 Dec 2026 15:16:46 +0000
Message-ID: <601396.patch.88b929e53f33@nixpkgs.nixlore.dev>
In-Reply-To: <601396@nixpkgs.nixlore.dev>
References: <601396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601396/commits/88b929e53f33285b52fc710ba7c4b0a9214d5cf7
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyvex uses bitstring.ConstBitStream, which was removed in bitstring 5.
---
 pkgs/development/python-modules/pyvex/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvex/default.nix b/pkgs/development/python-modules/pyvex/default.nix
index d40fca51154e..e92c987190d4 100644
--- a/pkgs/development/python-modules/pyvex/default.nix
+++ b/pkgs/development/python-modules/pyvex/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  bitstring,
+  bitstring_4,
   buildPackages,
   buildPythonPackage,
   cffi,
@@ -34,7 +34,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   dependencies = [
-    bitstring
+    bitstring_4
     cffi
   ];
 
@@ -70,6 +70,7 @@ buildPythonPackage (finalAttrs: {
       lgpl21Plus
     ];
     maintainers = with lib.maintainers; [
+      MishowHD
       connornelson
       fab
     ];
