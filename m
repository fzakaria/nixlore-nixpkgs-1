From: "Brandt Keller" <brandt.keller@defenseunicorns.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] fix(zarf): proper formatting
Date: Sat, 08 Mar 2025 19:06:22 +0000
Message-ID: <388272.patch.66a95275fc00@nixpkgs.nixlore.dev>
In-Reply-To: <388272@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272/commits/66a95275fc00c96d699e9a2aacb6aa215682662e
X-GitHub-Login: brandtkeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Brandt Keller <brandt.keller@defenseunicorns.com>
---
 pkgs/by-name/za/zarf/package.nix | 35 ++++++++++++++++++++------------
 1 file changed, 22 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index d15377335bed..72adbddb14a4 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -1,10 +1,18 @@
-{ lib, buildGoModule, fetchFromGitHub, installShellFiles, stdenv, git }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+  git,
+}:
 
 let
   # Convert UNIX timestamp to ISO 8601 format (Go's expected format)
   buildDate = builtins.toString builtins.currentTime;
 
-in buildGoModule rec {
+in
+buildGoModule rec {
   pname = "zarf";
   version = "0.50.0";
 
@@ -63,21 +71,22 @@ in buildGoModule rec {
     "k8s.io/component-base/version.buildDate=1970-01-01T00:00:00Z"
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
