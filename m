From: "Brandt Keller" <brandt.keller@defenseunicorns.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] fix(zarf); nixfmt
Date: Sat, 08 Mar 2025 19:06:21 +0000
Message-ID: <388272.patch.32d60bf7eeb9@nixpkgs.nixlore.dev>
In-Reply-To: <388272@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272/commits/32d60bf7eeb9d9585c02fa93edf352b0ff902cd7
X-GitHub-Login: brandtkeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Brandt Keller <brandt.keller@defenseunicorns.com>
---
 pkgs/by-name/za/zarf/package.nix | 35 ++++++++++++--------------------
 1 file changed, 13 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index eac67c9358a5..d15377335bed 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -1,18 +1,10 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  stdenv,
-  git
-}:
+{ lib, buildGoModule, fetchFromGitHub, installShellFiles, stdenv, git }:
 
 let
   # Convert UNIX timestamp to ISO 8601 format (Go's expected format)
   buildDate = builtins.toString builtins.currentTime;
 
-in
-buildGoModule rec {
+in buildGoModule rec {
   pname = "zarf";
   version = "0.50.0";
 
@@ -71,22 +63,21 @@ buildGoModule rec {
     "k8s.io/component-base/version.buildDate=1970-01-01T00:00:00Z"
   ];
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    export K9S_LOGS_DIR=$(mktemp -d)
-    installShellCompletion --cmd zarf \
-      --bash <($out/bin/zarf completion --no-log-file bash) \
-      --fish <($out/bin/zarf completion --no-log-file fish) \
-      --zsh  <($out/bin/zarf completion --no-log-file zsh)
-  '';
+  postInstall =
+    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      export K9S_LOGS_DIR=$(mktemp -d)
+      installShellCompletion --cmd zarf \
+        --bash <($out/bin/zarf completion --no-log-file bash) \
+        --fish <($out/bin/zarf completion --no-log-file fish) \
+        --zsh  <($out/bin/zarf completion --no-log-file zsh)
+    '';
 
   meta = with lib; {
-    description = "DevSecOps for Air Gap & Limited-Connection Systems. https://zarf.dev";
+    description =
+      "DevSecOps for Air Gap & Limited-Connection Systems. https://zarf.dev";
     mainProgram = "zarf";
     homepage = "https://github.com/zarf-dev/zarf.git";
     license = licenses.asl20;
-    maintainers = with maintainers; [
-      brandtkeller
-      ragingpastry
-    ];
+    maintainers = with maintainers; [ brandtkeller ragingpastry ];
   };
 }
