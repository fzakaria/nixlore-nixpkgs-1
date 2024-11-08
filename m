From: =?utf-8?q?=E8=97=8D+85CD?= <50108258+kwaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hatsu: 0.2.2 -> 0.3.0
Date: Fri, 08 Nov 2024 06:07:18 +0000
Message-ID: <354408.patch.2a4fc94d33fb@nixpkgs.nixlore.dev>
In-Reply-To: <354408@nixpkgs.nixlore.dev>
References: <354408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354408/commits/2a4fc94d33fbc4ca2ba1a52e34779cb1f4f88bc5
X-GitHub-Login: kwaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/importantimport/hatsu/releases/tag/v0.3.0
---
 pkgs/by-name/ha/hatsu/package.nix | 26 ++++++++++----------------
 1 file changed, 10 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ha/hatsu/package.nix b/pkgs/by-name/ha/hatsu/package.nix
index a5f5131d78ec..c395195a16a2 100644
--- a/pkgs/by-name/ha/hatsu/package.nix
+++ b/pkgs/by-name/ha/hatsu/package.nix
@@ -1,28 +1,21 @@
-{ cmake
-, fetchFromGitHub
-, gitUpdater
-, lib
-, openssl
-, pkg-config
-, rustPlatform
+{
+  fetchFromGitHub,
+  gitUpdater,
+  lib,
+  rustPlatform,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "hatsu";
-  version = "0.2.2";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "importantimport";
     repo = "hatsu";
-    rev = "v${version}";
-    hash = "sha256-iQrwqv5q002rJMcvUhlsLVN3O7mHyL5zmLGjegZDVG0=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-K+8X/bNPdjxBSJdlFIXUUOXlTq7Cgol3fFToj5KzbeE=";
   };
 
-  cargoHash = "sha256-LkGkifmHy7cEGrPg0WCf1nCGfcW60AGWQSB0Zb01mk0=";
-
-  nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ openssl ];
-
-  env = { OPENSSL_NO_VENDOR = true; };
+  cargoHash = "sha256-+fNFy3WnQKtDjpNU3veoR2JrBNHj6/Wz2MQP38SR23I=";
 
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
@@ -32,6 +25,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Self-hosted and fully-automated ActivityPub bridge for static sites";
     homepage = "https://github.com/importantimport/hatsu";
+    changelog = "https://github.com/importantimport/hatsu/releases/tag/v${version}";
     license = lib.licenses.agpl3Only;
     mainProgram = "hatsu";
     maintainers = with lib.maintainers; [ kwaa ];
