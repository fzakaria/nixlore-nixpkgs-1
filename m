From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] kryptor: nixfmt
Date: Tue, 10 Dec 2024 13:25:09 +0000
Message-ID: <363917.patch.716d72c1368e@nixpkgs.nixlore.dev>
In-Reply-To: <363917@nixpkgs.nixlore.dev>
References: <363917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363917/commits/716d72c1368e595c96c2215893c9513cb86037d5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9431dcc532d830af6585ddaaa6518af485d6263d)
---
 pkgs/by-name/kr/kryptor/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/kr/kryptor/package.nix b/pkgs/by-name/kr/kryptor/package.nix
index a130ba4370c5..bf61ebc10d12 100644
--- a/pkgs/by-name/kr/kryptor/package.nix
+++ b/pkgs/by-name/kr/kryptor/package.nix
@@ -1,7 +1,8 @@
-{ lib
-, buildDotnetModule
-, fetchFromGitHub
-, dotnetCorePackages
+{
+  lib,
+  buildDotnetModule,
+  fetchFromGitHub,
+  dotnetCorePackages,
 }:
 
 buildDotnetModule rec {
@@ -19,9 +20,9 @@ buildDotnetModule rec {
   projectFile = "src/Kryptor.sln";
   nugetDeps = ./deps.nix;
 
-  executables = ["kryptor"];
+  executables = [ "kryptor" ];
 
-  dotnetFlags = ["-p:IncludeNativeLibrariesForSelfExtract=true"];
+  dotnetFlags = [ "-p:IncludeNativeLibrariesForSelfExtract=true" ];
 
   meta = {
     changelog = "https://github.com/samuel-lucas6/Kryptor/releases/tag/v${version}";
@@ -29,7 +30,9 @@ buildDotnetModule rec {
     homepage = "https://github.com/samuel-lucas6/Kryptor";
     license = lib.licenses.gpl3Only;
     mainProgram = "kryptor";
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = with lib.maintainers; [
+      arthsmn
+    ];
     platforms = lib.platforms.all;
   };
 }
