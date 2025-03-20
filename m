From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] invidious: 2.20241110.0 -> 2.20250314.0
Date: Thu, 20 Mar 2025 00:07:33 +0000
Message-ID: <391408.patch.249bc152cb96@nixpkgs.nixlore.dev>
In-Reply-To: <391408@nixpkgs.nixlore.dev>
References: <391408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391408/commits/249bc152cb96037d6fb448c47cd89842dc0dd7b9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/iv-org/invidious/compare/v2.20241110.0...v2.20250314.0

Changelog:
https://github.com/iv-org/invidious/releases/tag/v2.20250314.0
(cherry picked from commit 4089d84cacf71be2ce982185db5406d2773a11bb)
---
 pkgs/by-name/in/invidious/package.nix   | 10 ----------
 pkgs/by-name/in/invidious/versions.json | 10 +++++-----
 2 files changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/in/invidious/package.nix b/pkgs/by-name/in/invidious/package.nix
index 17ef1504e805..6157e59d01da 100644
--- a/pkgs/by-name/in/invidious/package.nix
+++ b/pkgs/by-name/in/invidious/package.nix
@@ -3,7 +3,6 @@
   callPackage,
   crystal,
   fetchFromGitHub,
-  fetchpatch,
   librsvg,
   pkg-config,
   libxml2,
@@ -87,15 +86,6 @@ crystal.buildCrystalPackage rec {
     sqlite
   ];
 
-  patches = [
-    # Fix proxied video streaming: https://github.com/iv-org/invidious/pull/4992
-    (fetchpatch {
-      name = "invidious-fix-video-proxy.patch";
-      url = "https://github.com/iv-org/invidious/compare/aa33d9b7ec5a41867c256542653ad8465fe22e7f~1...3ac8978e96069e58a02e91fc29bf52b8fc651d5c.patch";
-      hash = "sha256-xENsVRfEE9ACLiniOgGMDfdC0ZtJge1e1Lak2orLJro=";
-    })
-  ];
-
   format = "crystal";
   shardsFile = ./shards.nix;
   crystalBinaries.invidious = {
diff --git a/pkgs/by-name/in/invidious/versions.json b/pkgs/by-name/in/invidious/versions.json
index 42094487b886..dec7874def98 100644
--- a/pkgs/by-name/in/invidious/versions.json
+++ b/pkgs/by-name/in/invidious/versions.json
@@ -1,11 +1,11 @@
 {
   "invidious": {
-    "hash": "sha256-O5Uv5Qat7Is/0gk0HVi8Hr2UPMLXQw7AwYnjOFaaTP8=",
-    "version": "2.20241110.0",
-    "date": "2024.11.10",
-    "commit": "5d2dd40b"
+    "hash": "sha256-OBD1QBzLPWZUz2PrMbwpjaH4bnirTkbm4HlCK4UZUbE=",
+    "version": "2.20250314.0",
+    "date": "2025.03.14",
+    "commit": "e23d0d1"
   },
   "videojs": {
-    "hash": "sha256-jED3zsDkPN8i6GhBBJwnsHujbuwlHdsVpVqa1/pzSH4="
+    "hash": "sha256-jED3zsDkPN8i6GhBBJwnsHujbuwlHdsVpVqa1/pzSH4"
   }
 }
