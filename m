From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] termscp: nixfmt
Date: Tue, 12 Nov 2024 15:50:32 +0000
Message-ID: <355461.patch.0b3e980d8f2a@nixpkgs.nixlore.dev>
In-Reply-To: <355461@nixpkgs.nixlore.dev>
References: <355461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355461/commits/0b3e980d8f2ac31e362082128505177731cedf3a
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/termscp/default.nix | 56 +++++++++++++----------
 1 file changed, 31 insertions(+), 25 deletions(-)

diff --git a/pkgs/tools/networking/termscp/default.nix b/pkgs/tools/networking/termscp/default.nix
index fedef1f3c691..122fe50e3ab0 100644
--- a/pkgs/tools/networking/termscp/default.nix
+++ b/pkgs/tools/networking/termscp/default.nix
@@ -1,15 +1,16 @@
-{ lib
-, stdenv
-, dbus
-, fetchFromGitHub
-, openssl
-, pkg-config
-, rustPlatform
-, AppKit
-, Cocoa
-, Foundation
-, Security
-, samba
+{
+  lib,
+  stdenv,
+  dbus,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  AppKit,
+  Cocoa,
+  Foundation,
+  Security,
+  samba,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -29,23 +30,28 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
 
-  buildInputs = [
-    dbus
-    openssl
-    samba
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    AppKit
-    Cocoa
-    Foundation
-    Security
-  ];
+  buildInputs =
+    [
+      dbus
+      openssl
+      samba
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      AppKit
+      Cocoa
+      Foundation
+      Security
+    ];
 
   # Needed to get openssl-sys to use pkg-config.
   OPENSSL_NO_VENDOR = 1;
 
-  env.NIX_CFLAGS_COMPILE = toString (lib.optionals stdenv.hostPlatform.isDarwin [
-    "-framework" "AppKit"
-  ]);
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      "-framework"
+      "AppKit"
+    ]
+  );
 
   # Requires network access
   doCheck = false;
