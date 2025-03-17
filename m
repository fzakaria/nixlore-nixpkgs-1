From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloudflared: update cloudflare-go to 1.22.5
Date: Mon, 17 Mar 2025 23:18:16 +0000
Message-ID: <390807.patch.434f2a0fd57e@nixpkgs.nixlore.dev>
In-Reply-To: <390807@nixpkgs.nixlore.dev>
References: <390807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390807/commits/434f2a0fd57eeb7c666bc337850311110a0d15f2
X-GitHub-Login: uku3lig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes QUIC errors in recent cloudflared versions
---
 .../networking/cloudflared/default.nix        | 22 ++++++++++++-------
 pkgs/top-level/all-packages.nix               |  6 ++---
 2 files changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
index a01d1f1399b0..63e74fdae317 100644
--- a/pkgs/applications/networking/cloudflared/default.nix
+++ b/pkgs/applications/networking/cloudflared/default.nix
@@ -1,11 +1,11 @@
-{ lib
-, stdenv
-, buildGoModule
-, fetchFromGitHub
-, callPackage
-, gitUpdater
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  callPackage,
+  gitUpdater,
 }:
-
 buildGoModule rec {
   pname = "cloudflared";
   version = "2025.2.1";
@@ -82,7 +82,13 @@ buildGoModule rec {
     changelog = "https://github.com/cloudflare/cloudflared/releases/tag/${version}";
     license = licenses.asl20;
     platforms = platforms.unix ++ platforms.windows;
-    maintainers = with maintainers; [ bbigras enorris thoughtpolice piperswe qjoly ];
+    maintainers = with maintainers; [
+      bbigras
+      enorris
+      thoughtpolice
+      piperswe
+      qjoly
+    ];
     mainProgram = "cloudflared";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2ea15c45003e..6e7806f9e813 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2080,12 +2080,12 @@ with pkgs;
     buildGoModule = buildGoModule.override {
       go = buildPackages.go_1_22.overrideAttrs {
         pname = "cloudflare-go";
-        version = "1.22.2-devel-cf";
+        version = "1.22.5-devel-cf";
         src = fetchFromGitHub {
           owner = "cloudflare";
           repo = "go";
-          rev = "ec0a014545f180b0c74dfd687698657a9e86e310";
-          sha256 = "sha256-oQQ9Jyh8TphZSCaHqaugTL7v0aeZjyOdVACz86I2KvU=";
+          rev = "af19da5605ca11f85776ef7af3384a02a315a52b";
+          hash = "sha256-6VT9CxlHkja+mdO1DeFoOTq7gjb3T5jcf2uf9TB/CkU=";
         };
       };
     };
