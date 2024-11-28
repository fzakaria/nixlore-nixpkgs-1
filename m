From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] taskwarrior3: reorder inputs
Date: Thu, 28 Nov 2024 16:48:27 +0000
Message-ID: <359893.patch.64be18585641@nixpkgs.nixlore.dev>
In-Reply-To: <359893@nixpkgs.nixlore.dev>
References: <359893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359893/commits/64be18585641e43b4140681b7467813773d0c48d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taskwarrior3/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
index 9619026b6c61..77eb93f6731e 100644
--- a/pkgs/by-name/ta/taskwarrior3/package.nix
+++ b/pkgs/by-name/ta/taskwarrior3/package.nix
@@ -1,13 +1,19 @@
 {
-  rustPlatform,
   lib,
   stdenv,
   fetchFromGitHub,
+
+  # nativeBuildInputs
   cmake,
+  rustPlatform,
+  installShellFiles,
+
+  # buildInputs
   libuuid,
-  nixosTests,
   xdg-utils,
-  installShellFiles,
+
+  # passthru.tests
+  nixosTests,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "taskwarrior";
@@ -35,8 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   nativeBuildInputs = [
     cmake
-    installShellFiles
     rustPlatform.cargoSetupHook
+    installShellFiles
   ];
 
   buildInputs = [
