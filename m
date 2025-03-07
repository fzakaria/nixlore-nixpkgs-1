From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] globalping-cli: format to rfc style
Date: Fri, 07 Mar 2025 03:49:25 +0000
Message-ID: <387793.patch.0662a9dea4c2@nixpkgs.nixlore.dev>
In-Reply-To: <387793@nixpkgs.nixlore.dev>
References: <387793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387793/commits/0662a9dea4c2b963c62f975b8e08eb11232aeaf3
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/globalping-cli/package.nix | 33 +++++++++++++++-------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gl/globalping-cli/package.nix b/pkgs/by-name/gl/globalping-cli/package.nix
index f03276735a3c..255ee632f171 100644
--- a/pkgs/by-name/gl/globalping-cli/package.nix
+++ b/pkgs/by-name/gl/globalping-cli/package.nix
@@ -1,4 +1,11 @@
-{ lib, buildGoModule, fetchFromGitHub, stdenv, installShellFiles, nix-update-script }:
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  stdenv,
+  installShellFiles,
+  nix-update-script,
+}:
 
 buildGoModule rec {
   pname = "globalping-cli";
@@ -17,7 +24,11 @@ buildGoModule rec {
 
   env.CGO_ENABLED = 0;
   subPackages = [ "." ];
-  ldflags = [ "-s" "-w" "-X main.version=${version}" ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
 
   preCheck = ''
     export HOME="$TMPDIR"
@@ -38,14 +49,16 @@ buildGoModule rec {
     in
     [ "-skip=^${builtins.concatStringsSep "|^" skippedTests}" ];
 
-  postInstall = ''
-    mv $out/bin/globalping-cli $out/bin/globalping
-  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd globalping \
-      --bash <($out/bin/globalping completion bash) \
-      --fish <($out/bin/globalping completion fish) \
-      --zsh <($out/bin/globalping completion zsh)
-  '';
+  postInstall =
+    ''
+      mv $out/bin/globalping-cli $out/bin/globalping
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd globalping \
+        --bash <($out/bin/globalping completion bash) \
+        --fish <($out/bin/globalping completion fish) \
+        --zsh <($out/bin/globalping completion zsh)
+    '';
 
   passthru.updateScript = nix-update-script { };
 
