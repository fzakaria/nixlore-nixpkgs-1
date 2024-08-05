From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] sbctl: nixfmt
Date: Mon, 05 Aug 2024 20:36:52 +0000
Message-ID: <332560.patch.fc30e169ac23@nixpkgs.nixlore.dev>
In-Reply-To: <332560@nixpkgs.nixlore.dev>
References: <332560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332560/commits/fc30e169ac2363c0d7886dfed44c5333114fa06a
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/by-name/sb/sbctl/package.nix | 55 ++++++++++++++++++++-----------
 1 file changed, 35 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/sb/sbctl/package.nix b/pkgs/by-name/sb/sbctl/package.nix
index 70f461686772..657afb7ea86a 100644
--- a/pkgs/by-name/sb/sbctl/package.nix
+++ b/pkgs/by-name/sb/sbctl/package.nix
@@ -1,11 +1,12 @@
-{ lib
-, buildGoModule
-, stdenv
-, fetchFromGitHub
-, installShellFiles
-, asciidoc
-, databasePath ? "/etc/secureboot"
-, nix-update-script
+{
+  lib,
+  buildGoModule,
+  stdenv,
+  fetchFromGitHub,
+  installShellFiles,
+  asciidoc,
+  databasePath ? "/etc/secureboot",
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -21,9 +22,17 @@ buildGoModule rec {
 
   vendorHash = "sha256-srfZ+TD93szabegwtzLTjB+uo8aj8mB4ecQ9m8er00A=";
 
-  ldflags = [ "-s" "-w" "-X github.com/foxboron/sbctl.DatabasePath=${databasePath}" "-X github.com/foxboron/sbctl.Version=${version}" ];
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/foxboron/sbctl.DatabasePath=${databasePath}"
+    "-X github.com/foxboron/sbctl.Version=${version}"
+  ];
 
-  nativeBuildInputs = [ installShellFiles asciidoc ];
+  nativeBuildInputs = [
+    installShellFiles
+    asciidoc
+  ];
 
   postBuild = ''
     make docs/sbctl.conf.5 docs/sbctl.8
@@ -31,17 +40,20 @@ buildGoModule rec {
 
   checkFlags = [
     # https://github.com/Foxboron/sbctl/issues/343
-    "-skip" "github.com/google/go-tpm-tools/.*"
+    "-skip"
+    "github.com/google/go-tpm-tools/.*"
   ];
 
-  postInstall = ''
-    installManPage docs/sbctl.conf.5 docs/sbctl.8
-  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd sbctl \
-      --bash <($out/bin/sbctl completion bash) \
-      --fish <($out/bin/sbctl completion fish) \
-      --zsh <($out/bin/sbctl completion zsh)
-  '';
+  postInstall =
+    ''
+      installManPage docs/sbctl.conf.5 docs/sbctl.8
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd sbctl \
+        --bash <($out/bin/sbctl completion bash) \
+        --fish <($out/bin/sbctl completion fish) \
+        --zsh <($out/bin/sbctl completion zsh)
+    '';
 
   passthru.updateScript = nix-update-script { };
 
@@ -50,7 +62,10 @@ buildGoModule rec {
     mainProgram = "sbctl";
     homepage = "https://github.com/Foxboron/sbctl";
     license = licenses.mit;
-    maintainers = with maintainers; [ raitobezarius Scrumplex ];
+    maintainers = with maintainers; [
+      raitobezarius
+      Scrumplex
+    ];
     # go-uefi do not support darwin at the moment:
     # see upstream on https://github.com/Foxboron/go-uefi/issues/13
     platforms = platforms.linux;
