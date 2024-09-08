From: "Florian Sanders" <florian.sanders@clever-cloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] clever-tools: fix formatting
Date: Sun, 08 Sep 2024 13:31:41 +0000
Message-ID: <340516.patch.90913cb1757f@nixpkgs.nixlore.dev>
In-Reply-To: <340516@nixpkgs.nixlore.dev>
References: <340516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340516/commits/90913cb1757f0338b0d12b3a41939ad3005a1045
X-GitHub-Login: florian-sanders-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clever-tools/package.nix | 31 +++++++++++++-----------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/cl/clever-tools/package.nix b/pkgs/by-name/cl/clever-tools/package.nix
index 228b3e608a6e..d55bf8a8bd22 100644
--- a/pkgs/by-name/cl/clever-tools/package.nix
+++ b/pkgs/by-name/cl/clever-tools/package.nix
@@ -1,9 +1,10 @@
-{ lib
-, buildNpmPackage
-, fetchFromGitHub
-, nodejs_18
-, installShellFiles
-, stdenv
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs_18,
+  installShellFiles,
+  stdenv,
 }:
 
 buildNpmPackage rec {
@@ -26,14 +27,16 @@ buildNpmPackage rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd clever \
-      --bash <($out/bin/clever --bash-autocomplete-script $out/bin/clever) \
-      --zsh <($out/bin/clever --zsh-autocomplete-script $out/bin/clever)
-  '' + ''
-    rm $out/bin/install-clever-completion
-    rm $out/bin/uninstall-clever-completion
-  '';
+  postInstall =
+    lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd clever \
+        --bash <($out/bin/clever --bash-autocomplete-script $out/bin/clever) \
+        --zsh <($out/bin/clever --zsh-autocomplete-script $out/bin/clever)
+    ''
+    + ''
+      rm $out/bin/install-clever-completion
+      rm $out/bin/uninstall-clever-completion
+    '';
 
   meta = with lib; {
     homepage = "https://github.com/CleverCloud/clever-tools";
