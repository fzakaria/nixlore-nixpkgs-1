From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] veilid: format using nixfmt
Date: Mon, 18 Nov 2024 14:32:39 +0000
Message-ID: <356974.patch.8a5a6905dde0@nixpkgs.nixlore.dev>
In-Reply-To: <356974@nixpkgs.nixlore.dev>
References: <356974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356974/commits/8a5a6905dde09e33b6bd1f75cbb7c03c6f3bb74d
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/veilid/default.nix | 41 +++++++++++++++---------
 1 file changed, 26 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/networking/veilid/default.nix b/pkgs/tools/networking/veilid/default.nix
index 3a60c442284a..7ce40cdf4ef0 100644
--- a/pkgs/tools/networking/veilid/default.nix
+++ b/pkgs/tools/networking/veilid/default.nix
@@ -1,15 +1,16 @@
-{ lib
-, stdenv
-, AppKit
-, Security
-, fetchFromGitLab
-, rustPlatform
-, protobuf
-, capnproto
-, cmake
-, testers
-, veilid
-, gitUpdater
+{
+  lib,
+  stdenv,
+  AppKit,
+  Security,
+  fetchFromGitLab,
+  rustPlatform,
+  protobuf,
+  capnproto,
+  cmake,
+  testers,
+  veilid,
+  gitUpdater,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -32,7 +33,10 @@ rustPlatform.buildRustPackage rec {
     protobuf
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ AppKit Security ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    AppKit
+    Security
+  ];
 
   cargoBuildFlags = [
     "--workspace"
@@ -42,7 +46,11 @@ rustPlatform.buildRustPackage rec {
 
   doCheck = false;
 
-  outputs = [ "out" "lib" "dev" ];
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
 
   postInstall = ''
     moveToOutput "lib" "$lib"
@@ -62,6 +70,9 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "veilid-server";
     homepage = "https://veilid.com";
     license = licenses.mpl20;
-    maintainers = with maintainers; [ bbigras qbit ];
+    maintainers = with maintainers; [
+      bbigras
+      qbit
+    ];
   };
 }
