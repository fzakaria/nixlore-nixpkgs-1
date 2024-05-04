From: =?utf-8?q?Jos=C3=A9_Ribeiro?= <work@jlbribeiro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zx: 7.2.3 -> 8.1.2
Date: Sat, 04 May 2024 21:44:52 +0000
Message-ID: <309121.patch.1e27f2320be9@nixpkgs.nixlore.dev>
In-Reply-To: <309121@nixpkgs.nixlore.dev>
References: <309121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309121/commits/1e27f2320be96b924353b308950fcf3e8f186421
X-GitHub-Login: jlbribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/zx/compare/7.2.3...8.1.2
Changelog:
- https://github.com/google/zx/releases/tag/8.0.0
- https://github.com/google/zx/releases/tag/8.0.1
- https://github.com/google/zx/releases/tag/8.0.2
- https://github.com/google/zx/releases/tag/8.1.0
- https://github.com/google/zx/releases/tag/8.1.1
- https://github.com/google/zx/releases/tag/8.1.2

Fixes #309047.
---
 pkgs/tools/system/zx/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/system/zx/default.nix b/pkgs/tools/system/zx/default.nix
index 1dec344ed3aa..a1ae3947b701 100644
--- a/pkgs/tools/system/zx/default.nix
+++ b/pkgs/tools/system/zx/default.nix
@@ -1,24 +1,26 @@
-{ lib
-, buildNpmPackage
-, fetchFromGitHub
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
 }:
 
 buildNpmPackage rec {
   pname = "zx";
-  version = "7.2.3";
+  version = "8.1.2";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "zx";
     rev = version;
-    hash = "sha256-YMfecNazmL8J+f80FdIRvr2upQ7VgXSkQQnm8z0Swhw=";
+    hash = "sha256-tv66idt+IfELc5TpMwDujJeIOi+kxFSl3RX3SrYL9ac=";
   };
 
-  npmDepsHash = "sha256-ywNd2LGjM35ecW4dnj0oNwdSX2CRy8i9OGKPIdI0UEQ=";
+  npmDepsHash = "sha256-WZJDbdqoy/JkKAR00nG4IdM6okHLsqfudHw0Gs+WntM=";
 
   meta = {
     description = "Tool for writing scripts using JavaScript";
     homepage = "https://github.com/google/zx";
+    changelog = "https://github.com/google/zx/releases/tag/${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ hlolli ];
     mainProgram = "zx";
