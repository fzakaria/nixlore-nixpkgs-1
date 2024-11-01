From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ja2-stracciatella: remove darwin stubs
Date: Fri, 01 Nov 2024 23:46:09 +0000
Message-ID: <353027.patch.4ded76e76e3d@nixpkgs.nixlore.dev>
In-Reply-To: <353027@nixpkgs.nixlore.dev>
References: <353027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353027/commits/4ded76e76e3d7f63dcc404d9e535bd32f9f1e834
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These should be NOOPs.
---
 pkgs/games/ja2-stracciatella/default.nix | 19 ++++++-------------
 pkgs/top-level/all-packages.nix          |  4 +---
 2 files changed, 7 insertions(+), 16 deletions(-)

diff --git a/pkgs/games/ja2-stracciatella/default.nix b/pkgs/games/ja2-stracciatella/default.nix
index 6ad1f4baa330..312a8c34e81e 100644
--- a/pkgs/games/ja2-stracciatella/default.nix
+++ b/pkgs/games/ja2-stracciatella/default.nix
@@ -10,8 +10,6 @@
   fltk,
   rapidjson,
   gtest,
-  Carbon,
-  Cocoa,
 }:
 let
   version = "0.17.0";
@@ -46,17 +44,12 @@ stdenv.mkDerivation {
     cmake
     python3
   ];
-  buildInputs =
-    [
-      SDL2
-      fltk
-      rapidjson
-      gtest
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      Carbon
-      Cocoa
-    ];
+  buildInputs = [
+    SDL2
+    fltk
+    rapidjson
+    gtest
+  ];
 
   patches = [
     ./remove-rust-buildstep.patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e4c00c5bcb56..3d8256aba770 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16340,9 +16340,7 @@ with pkgs;
   # used as base package for iortcw forks
   iortcw_sp = callPackage ../games/iortcw/sp.nix { };
 
-  ja2-stracciatella = callPackage ../games/ja2-stracciatella {
-    inherit (darwin.apple_sdk.frameworks) Carbon Cocoa;
-  };
+  ja2-stracciatella = callPackage ../games/ja2-stracciatella { };
 
   katagoWithCuda = katago.override {
     backend = "cuda";
