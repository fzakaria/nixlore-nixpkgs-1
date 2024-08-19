From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lsd: format with nixfmt
Date: Mon, 19 Aug 2024 17:15:42 +0000
Message-ID: <335862.patch.c326c7959f4e@nixpkgs.nixlore.dev>
In-Reply-To: <335862@nixpkgs.nixlore.dev>
References: <335862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335862/commits/c326c7959f4e0ec8d33ba43e1af477f777b52424
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ludovico Piero <lewdovico@gnuweeb.org>
---
 pkgs/by-name/ls/lsd/package.nix | 34 ++++++++++++++++++---------------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ls/lsd/package.nix b/pkgs/by-name/ls/lsd/package.nix
index 0d21a36841b2..4561129e9d18 100644
--- a/pkgs/by-name/ls/lsd/package.nix
+++ b/pkgs/by-name/ls/lsd/package.nix
@@ -1,13 +1,13 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
-, rustPlatform
-, installShellFiles
-, darwin
-, pandoc
-, testers
-, lsd
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  installShellFiles,
+  darwin,
+  pandoc,
+  testers,
+  lsd,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -23,7 +23,10 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-R+mOpZQLY6VFfxhCSk2MZmoCRGT49knBH9k4C6Z6KuQ=";
 
-  nativeBuildInputs = [ installShellFiles pandoc ];
+  nativeBuildInputs = [
+    installShellFiles
+    pandoc
+  ];
 
   buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
 
@@ -40,15 +43,16 @@ rustPlatform.buildRustPackage rec {
   # Found argument '--test-threads' which wasn't expected, or isn't valid in this context
   doCheck = false;
 
-  passthru.tests.version = testers.testVersion {
-    package = lsd;
-  };
+  passthru.tests.version = testers.testVersion { package = lsd; };
 
   meta = with lib; {
     homepage = "https://github.com/lsd-rs/lsd";
     description = "Next gen ls command";
     license = licenses.asl20;
-    maintainers = with maintainers; [ zowoq SuperSandro2000 ];
+    maintainers = with maintainers; [
+      zowoq
+      SuperSandro2000
+    ];
     mainProgram = "lsd";
   };
 }
