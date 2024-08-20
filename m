From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nasmfmt: remove vendored go.mod
Date: Tue, 20 Aug 2024 10:16:04 +0000
Message-ID: <336037.patch.ca419fa75599@nixpkgs.nixlore.dev>
In-Reply-To: <336037@nixpkgs.nixlore.dev>
References: <336037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336037/commits/ca419fa7559912e0bbe39145f0c4e7f1518c868f
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can use go mod init instead, as the project has no dependencies.

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/development/tools/nasmfmt/default.nix | 12 ++++++++----
 pkgs/development/tools/nasmfmt/go.mod      |  3 ---
 2 files changed, 8 insertions(+), 7 deletions(-)
 delete mode 100644 pkgs/development/tools/nasmfmt/go.mod

diff --git a/pkgs/development/tools/nasmfmt/default.nix b/pkgs/development/tools/nasmfmt/default.nix
index 0b6aaea05f70..850f0303e825 100644
--- a/pkgs/development/tools/nasmfmt/default.nix
+++ b/pkgs/development/tools/nasmfmt/default.nix
@@ -1,6 +1,10 @@
-{ lib, buildGoModule, fetchFromGitHub }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
 
-buildGoModule rec {
+buildGoModule {
   pname = "nasmfmt";
   version = "unstable-2022-09-15";
 
@@ -14,10 +18,10 @@ buildGoModule rec {
   vendorHash = null;
 
   preBuild = ''
-    cp ${./go.mod} go.mod
+    go mod init github.com/yamnikov-oleg/nasmfmt
   '';
 
-  ldflags = [ "-s" "-w" ];
+  ldflags = [ "-s" ];
 
   meta = with lib; {
     description = "Formatter for NASM source files";
diff --git a/pkgs/development/tools/nasmfmt/go.mod b/pkgs/development/tools/nasmfmt/go.mod
deleted file mode 100644
index 0dfb1521c9e5..000000000000
--- a/pkgs/development/tools/nasmfmt/go.mod
+++ /dev/null
@@ -1,3 +0,0 @@
-module github.com/yamnikov-oleg/nasmfmt
-
-go 1.18
