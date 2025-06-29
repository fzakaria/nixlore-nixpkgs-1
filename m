From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adrgen: 0.4.0-beta -> 0.4.1-beta
Date: Sun, 29 Jun 2025 04:19:41 +0000
Message-ID: <420914.patch.af2ca0a571aa@nixpkgs.nixlore.dev>
In-Reply-To: <420914@nixpkgs.nixlore.dev>
References: <420914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420914/commits/af2ca0a571aa48877c4297d7d754dede30ed1d55
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/asiermarques/adrgen/compare/refs/tags/v0.4.0-beta...refs/tags/v0.4.1-beta
---
 pkgs/by-name/ad/adrgen/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ad/adrgen/package.nix b/pkgs/by-name/ad/adrgen/package.nix
index 9a67a6bd6c68..81b2b1581fcb 100644
--- a/pkgs/by-name/ad/adrgen/package.nix
+++ b/pkgs/by-name/ad/adrgen/package.nix
@@ -2,31 +2,21 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  fetchpatch,
   testers,
   adrgen,
 }:
 
 buildGoModule rec {
   pname = "adrgen";
-  version = "0.4.0-beta";
+  version = "0.4.1-beta";
 
   src = fetchFromGitHub {
     owner = "asiermarques";
     repo = "adrgen";
     tag = "v${version}";
-    hash = "sha256-2ZE/orsfwL59Io09c4yfXt2enVmpSM/QHlUMgyd9RYQ=";
+    hash = "sha256-9EiJe5shhwbjLIvUQMUTSGTgCA+r3RdkLkPRPoWvZ3g=";
   };
 
-  patches = [
-    # https://github.com/asiermarques/adrgen/pull/14
-    (fetchpatch {
-      name = "update-x-sys-for-go-1.18-on-aarch64-darwin.patch";
-      url = "https://github.com/asiermarques/adrgen/commit/485dc383106467d1029ee6d92c9bcbc3c2281626.patch";
-      hash = "sha256-38ktHrRgW5ysQmafvFthNtkZ6nnM61z4yEA7wUGmWb4=";
-    })
-  ];
-
   vendorHash = "sha256-RXwwv3Q/kQ6FondpiUm5XZogAVK2aaVmKu4hfr+AnAM=";
 
   passthru.tests.version = testers.testVersion {
