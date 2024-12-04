From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ripasso-cursive: format
Date: Wed, 04 Dec 2024 12:04:09 +0000
Message-ID: <361736.patch.15562307c850@nixpkgs.nixlore.dev>
In-Reply-To: <361736@nixpkgs.nixlore.dev>
References: <361736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361736/commits/15562307c850e374ebc339dd13823a8d39253e66
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ripasso/cursive.nix | 53 +++++++++++++------------
 1 file changed, 28 insertions(+), 25 deletions(-)

diff --git a/pkgs/tools/security/ripasso/cursive.nix b/pkgs/tools/security/ripasso/cursive.nix
index fe216b91ff91..21641754374b 100644
--- a/pkgs/tools/security/ripasso/cursive.nix
+++ b/pkgs/tools/security/ripasso/cursive.nix
@@ -1,18 +1,19 @@
-{ stdenv
-, lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, python3
-, openssl
-, libgpg-error
-, gpgme
-, xorg
-, nettle
-, clang
-, AppKit
-, Security
-, installShellFiles
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  python3,
+  openssl,
+  libgpg-error,
+  gpgme,
+  xorg,
+  nettle,
+  clang,
+  AppKit,
+  Security,
+  installShellFiles,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -43,16 +44,18 @@ rustPlatform.buildRustPackage rec {
     rustPlatform.bindgenHook
   ];
 
-  buildInputs = [
-    openssl
-    libgpg-error
-    gpgme
-    xorg.libxcb
-    nettle
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    AppKit
-    Security
-  ];
+  buildInputs =
+    [
+      openssl
+      libgpg-error
+      gpgme
+      xorg.libxcb
+      nettle
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      AppKit
+      Security
+    ];
 
   preCheck = ''
     export HOME=$TMPDIR
