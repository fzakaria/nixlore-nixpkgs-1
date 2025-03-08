From: "Brandt Keller" <brandt.keller@defenseunicorns.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] fix(zarf): fix formatting for requirements
Date: Sat, 08 Mar 2025 19:06:16 +0000
Message-ID: <388272.patch.978d8682f2db@nixpkgs.nixlore.dev>
In-Reply-To: <388272@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272/commits/978d8682f2db477e1b092bd0ae0ea47fbffa0acb
X-GitHub-Login: brandtkeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Brandt Keller <brandt.keller@defenseunicorns.com>
---
 pkgs/by-name/za/zarf/package.nix | 34 ++++++++++++++++++++------------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index a9aa83f1bcbb..db35bc65e684 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -1,10 +1,17 @@
-{ lib, buildGoModule, fetchFromGitHub, installShellFiles, stdenv, }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+}:
 
 let
   # Convert UNIX timestamp to ISO 8601 format (Go's expected format)
   buildDate = builtins.toString builtins.currentTime;
 
-in buildGoModule rec {
+in
+buildGoModule rec {
   pname = "zarf";
   version = "0.49.1";
 
@@ -64,21 +71,22 @@ in buildGoModule rec {
     "k8s.io/component-base/version.buildDate=${buildDate}"
   ];
 
-  postInstall =
-    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-      export K9S_LOGS_DIR=$(mktemp -d)
-      installShellCompletion --cmd zarf \
-        --bash <($out/bin/zarf completion --no-log-file bash) \
-        --fish <($out/bin/zarf completion --no-log-file fish) \
-        --zsh  <($out/bin/zarf completion --no-log-file zsh)
-    '';
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    export K9S_LOGS_DIR=$(mktemp -d)
+    installShellCompletion --cmd zarf \
+      --bash <($out/bin/zarf completion --no-log-file bash) \
+      --fish <($out/bin/zarf completion --no-log-file fish) \
+      --zsh  <($out/bin/zarf completion --no-log-file zsh)
+  '';
 
   meta = with lib; {
-    description =
-      "DevSecOps for Air Gap & Limited-Connection Systems. https://zarf.dev";
+    description = "DevSecOps for Air Gap & Limited-Connection Systems. https://zarf.dev";
     mainProgram = "zarf";
     homepage = "https://github.com/zarf-dev/zarf.git";
     license = licenses.asl20;
-    maintainers = with maintainers; [ brandtkeller ragingpastry ];
+    maintainers = with maintainers; [
+      brandtkeller
+      ragingpastry
+    ];
   };
 }
