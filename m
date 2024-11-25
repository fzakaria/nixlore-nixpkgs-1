From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pixi: format with nixfmt
Date: Mon, 25 Nov 2024 07:16:38 +0000
Message-ID: <358901.patch.2e942b4805bc@nixpkgs.nixlore.dev>
In-Reply-To: <358901@nixpkgs.nixlore.dev>
References: <358901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358901/commits/2e942b4805bcfa7ce08fe65cf72dce3641e278b8
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixi/package.nix | 48 ++++++++++++++++++++------------
 1 file changed, 30 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
index b82ae5bb76ab..c7fc869459d8 100644
--- a/pkgs/by-name/pi/pixi/package.nix
+++ b/pkgs/by-name/pi/pixi/package.nix
@@ -1,14 +1,15 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, libgit2
-, openssl
-, installShellFiles
-, darwin
-, testers
-, pixi
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libgit2,
+  openssl,
+  installShellFiles,
+  darwin,
+  testers,
+  pixi,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -38,12 +39,20 @@ rustPlatform.buildRustPackage rec {
     installShellFiles
   ];
 
-  buildInputs = [
-    libgit2
-    openssl
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin (
-    with darwin.apple_sdk_11_0.frameworks; [ CoreFoundation IOKit SystemConfiguration Security ]
-  );
+  buildInputs =
+    [
+      libgit2
+      openssl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin (
+      with darwin.apple_sdk_11_0.frameworks;
+      [
+        CoreFoundation
+        IOKit
+        SystemConfiguration
+        Security
+      ]
+    );
 
   env = {
     LIBGIT2_NO_VENDOR = 1;
@@ -68,7 +77,10 @@ rustPlatform.buildRustPackage rec {
     description = "Package management made easy";
     homepage = "https://pixi.sh/";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ aaronjheng edmundmiller ];
+    maintainers = with maintainers; [
+      aaronjheng
+      edmundmiller
+    ];
     mainProgram = "pixi";
   };
 }
