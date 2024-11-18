From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] quill: format using nixfmt
Date: Mon, 18 Nov 2024 11:18:15 +0000
Message-ID: <356925.patch.3d728b1d9af8@nixpkgs.nixlore.dev>
In-Reply-To: <356925@nixpkgs.nixlore.dev>
References: <356925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356925/commits/3d728b1d9af87fea4b663af7ef5f07bc98497e7b
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/quill/default.nix | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/security/quill/default.nix b/pkgs/tools/security/quill/default.nix
index 3aa2e6525b62..07cf78181d01 100644
--- a/pkgs/tools/security/quill/default.nix
+++ b/pkgs/tools/security/quill/default.nix
@@ -1,4 +1,15 @@
-{ lib, stdenv, rustPlatform, fetchFromGitHub, openssl, Security, libiconv, pkg-config, protobuf, buildPackages }:
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  openssl,
+  Security,
+  libiconv,
+  pkg-config,
+  protobuf,
+  buildPackages,
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "quill";
@@ -39,9 +50,16 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  nativeBuildInputs = [ pkg-config protobuf ];
-  buildInputs = [ openssl ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security libiconv ];
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      Security
+      libiconv
+    ];
 
   meta = with lib; {
     homepage = "https://github.com/dfinity/quill";
