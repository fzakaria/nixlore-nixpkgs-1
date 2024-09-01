From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] liberasurecode: format with nixfmt-rfc-style
Date: Sun, 01 Sep 2024 19:45:44 +0000
Message-ID: <338883.patch.7fc4e0e7c6ba@nixpkgs.nixlore.dev>
In-Reply-To: <338883@nixpkgs.nixlore.dev>
References: <338883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338883/commits/7fc4e0e7c6ba59580b413492374e7525fd7e3073
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/liberasurecode/default.nix           | 27 ++++++++++++-------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/misc/liberasurecode/default.nix b/pkgs/applications/misc/liberasurecode/default.nix
index f94496d0b125..e501324ecee5 100644
--- a/pkgs/applications/misc/liberasurecode/default.nix
+++ b/pkgs/applications/misc/liberasurecode/default.nix
@@ -1,17 +1,22 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, doxygen
-, installShellFiles
-, zlib
+{
+  lib,
+  stdenv,
+  autoreconfHook,
+  doxygen,
+  fetchFromGitHub,
+  installShellFiles,
+  zlib,
 }:
 
 stdenv.mkDerivation rec {
   pname = "liberasurecode";
   version = "1.6.3";
 
-  outputs = [ "out" "dev" "doc" ];
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
 
   src = fetchFromGitHub {
     owner = "openstack";
@@ -28,7 +33,11 @@ stdenv.mkDerivation rec {
       --replace "-Werror" ""
   '';
 
-  nativeBuildInputs = [ autoreconfHook doxygen installShellFiles ];
+  nativeBuildInputs = [
+    autoreconfHook
+    doxygen
+    installShellFiles
+  ];
 
   buildInputs = [ zlib ];
 
