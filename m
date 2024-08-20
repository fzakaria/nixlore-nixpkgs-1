From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] evmdis: remove vendored go.mod
Date: Tue, 20 Aug 2024 10:16:05 +0000
Message-ID: <336037.patch.e6d9b787ed59@nixpkgs.nixlore.dev>
In-Reply-To: <336037@nixpkgs.nixlore.dev>
References: <336037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336037/commits/e6d9b787ed594b654dd5af3f680c2a85d5a61b76
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can use go mod init instead, as the project has no dependencies.

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/development/tools/analysis/evmdis/default.nix | 11 +++++++----
 pkgs/development/tools/analysis/evmdis/go.mod      |  3 ---
 2 files changed, 7 insertions(+), 7 deletions(-)
 delete mode 100644 pkgs/development/tools/analysis/evmdis/go.mod

diff --git a/pkgs/development/tools/analysis/evmdis/default.nix b/pkgs/development/tools/analysis/evmdis/default.nix
index 99181764dd04..ade3f53ddef2 100644
--- a/pkgs/development/tools/analysis/evmdis/default.nix
+++ b/pkgs/development/tools/analysis/evmdis/default.nix
@@ -1,4 +1,8 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
 
 buildGoModule {
   pname = "evmdis";
@@ -14,11 +18,10 @@ buildGoModule {
   vendorHash = null;
 
   preBuild = ''
-    # Add go modules support
-    cp ${./go.mod} go.mod
+    go mod init github.com/Arachnid/evmdis
   '';
 
-  ldflags = [ "-s" "-w" ];
+  ldflags = [ "-s" ];
 
   meta = with lib; {
     homepage = "https://github.com/Arachnid/evmdis";
diff --git a/pkgs/development/tools/analysis/evmdis/go.mod b/pkgs/development/tools/analysis/evmdis/go.mod
deleted file mode 100644
index d71cfe70845d..000000000000
--- a/pkgs/development/tools/analysis/evmdis/go.mod
+++ /dev/null
@@ -1,3 +0,0 @@
-module github.com/Arachnid/evmdis
-
-go 1.18
