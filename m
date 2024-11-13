From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/50] azurite: format rfc style
Date: Wed, 13 Nov 2024 01:03:03 +0000
Message-ID: <355564.patch.8305726347ae@nixpkgs.nixlore.dev>
In-Reply-To: <355564@nixpkgs.nixlore.dev>
References: <355564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355564/commits/8305726347ae88d09ea5267cddc617818917ec5a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azurite/package.nix | 37 +++++++++++++++++------------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/az/azurite/package.nix b/pkgs/by-name/az/azurite/package.nix
index de63807785f2..cb4a4bfecf74 100644
--- a/pkgs/by-name/az/azurite/package.nix
+++ b/pkgs/by-name/az/azurite/package.nix
@@ -1,11 +1,12 @@
-{ lib
-, buildNpmPackage
-, fetchFromGitHub
-, stdenv
-, darwin
-, libsecret
-, pkg-config
-, python3
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  stdenv,
+  darwin,
+  libsecret,
+  pkg-config,
+  python3,
 }:
 
 buildNpmPackage rec {
@@ -21,13 +22,19 @@ buildNpmPackage rec {
 
   npmDepsHash = "sha256-+ptjsz2MDIB/aqu4UxkBLCcehtamFdmswNUsHs23LuE=";
 
-  nativeBuildInputs = [ pkg-config python3 ];
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    libsecret
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin; [
-    Security
-    apple_sdk.frameworks.AppKit
-  ]);
+  nativeBuildInputs = [
+    pkg-config
+    python3
+  ];
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [ libsecret ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin (
+      with darwin;
+      [
+        Security
+        apple_sdk.frameworks.AppKit
+      ]
+    );
 
   meta = {
     description = "An open source Azure Storage API compatible server";
