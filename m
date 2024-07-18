From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] turbo: format with nixfmt
Date: Thu, 18 Jul 2024 23:56:41 +0000
Message-ID: <328295.patch.43c6d9a1c175@nixpkgs.nixlore.dev>
In-Reply-To: <328295@nixpkgs.nixlore.dev>
References: <328295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328295/commits/43c6d9a1c17511ed04904808c22428fdd8c26d8f
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/turbo-unwrapped/package.nix | 61 ++++++++++++---------
 pkgs/by-name/tu/turbo/package.nix           | 10 +++-
 2 files changed, 43 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
index 952bf661f735..6107e27bfa12 100644
--- a/pkgs/by-name/tu/turbo-unwrapped/package.nix
+++ b/pkgs/by-name/tu/turbo-unwrapped/package.nix
@@ -1,20 +1,21 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, protobuf
-, rustPlatform
-, pkg-config
-, openssl
-, extra-cmake-modules
-, fontconfig
-, rust-jemalloc-sys
-, testers
-, turbo
-, nix-update-script
-, darwin
-, capnproto
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  protobuf,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  extra-cmake-modules,
+  fontconfig,
+  rust-jemalloc-sys,
+  testers,
+  turbo,
+  nix-update-script,
+  darwin,
+  capnproto,
 }:
-rustPlatform.buildRustPackage rec{
+rustPlatform.buildRustPackage rec {
   pname = "turbo-unwrapped";
   version = "1.13.2";
   src = fetchFromGitHub {
@@ -41,22 +42,30 @@ rustPlatform.buildRustPackage rec{
     protobuf
     capnproto
   ];
-  buildInputs = [
-    openssl
-    fontconfig
-    rust-jemalloc-sys
-  ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk_11_0.frameworks; [
-      IOKit
-      CoreServices
-      CoreFoundation
-  ]);
+  buildInputs =
+    [
+      openssl
+      fontconfig
+      rust-jemalloc-sys
+    ]
+    ++ lib.optionals stdenv.isDarwin (
+      with darwin.apple_sdk_11_0.frameworks;
+      [
+        IOKit
+        CoreServices
+        CoreFoundation
+      ]
+    );
 
   # Browser tests time out with chromium and google-chrome
   doCheck = false;
 
   passthru = {
     updateScript = nix-update-script {
-      extraArgs = [ "--version-regex" "^\d+\.\d+\.\d+$" ];
+      extraArgs = [
+        "--version-regex"
+        "^\d+\.\d+\.\d+$"
+      ];
     };
     tests.version = testers.testVersion { package = turbo; };
   };
diff --git a/pkgs/by-name/tu/turbo/package.nix b/pkgs/by-name/tu/turbo/package.nix
index 89551f02da46..0a291bb15bb4 100644
--- a/pkgs/by-name/tu/turbo/package.nix
+++ b/pkgs/by-name/tu/turbo/package.nix
@@ -1,5 +1,11 @@
-{ lib, symlinkJoin, makeWrapper, turbo-unwrapped
-, disableTelemetry ? true, disableUpdateNotifier ? true }:
+{
+  lib,
+  symlinkJoin,
+  makeWrapper,
+  turbo-unwrapped,
+  disableTelemetry ? true,
+  disableUpdateNotifier ? true,
+}:
 
 symlinkJoin {
   pname = "turbo";
