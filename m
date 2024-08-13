From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cowsay: format with nixfmt-rfc-style
Date: Tue, 13 Aug 2024 19:28:21 +0000
Message-ID: <334458.patch.0cb6287b21eb@nixpkgs.nixlore.dev>
In-Reply-To: <334458@nixpkgs.nixlore.dev>
References: <334458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334458/commits/0cb6287b21eb0e3de118e6528a66f0df91ea289c
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cowsay/default.nix | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/misc/cowsay/default.nix b/pkgs/tools/misc/cowsay/default.nix
index 5888e439a589..b3a4cd87cb1c 100644
--- a/pkgs/tools/misc/cowsay/default.nix
+++ b/pkgs/tools/misc/cowsay/default.nix
@@ -1,10 +1,21 @@
-{ lib, stdenv, perl, fetchFromGitHub, makeWrapper, nix-update-script, testers }:
+{
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  nix-update-script,
+  perl,
+  stdenv,
+  testers,
+}:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cowsay";
   version = "3.8.1";
 
-  outputs = [ "out" "man" ];
+  outputs = [
+    "out"
+    "man"
+  ];
 
   src = fetchFromGitHub {
     owner = "cowsay-org";
@@ -14,17 +25,16 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ makeWrapper ];
+
   buildInputs = [ perl ];
 
+  makeFlags = [ "prefix=${placeholder "out"}" ];
+
   postInstall = ''
     wrapProgram $out/bin/cowsay \
       --suffix COWPATH : $out/share/cowsay/cows
   '';
 
-  makeFlags = [
-    "prefix=${placeholder "out"}"
-  ];
-
   passthru = {
     updateScript = nix-update-script { };
     tests.version = testers.testVersion {
@@ -39,7 +49,10 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/cowsay-org/cowsay/releases/tag/v${finalAttrs.version}";
     license = licenses.gpl3Only;
     platforms = platforms.all;
-    maintainers = with maintainers; [ rob anthonyroussel ];
+    maintainers = with maintainers; [
+      rob
+      anthonyroussel
+    ];
     mainProgram = "cowsay";
   };
 })
