From: "Bryce Berger" <bryce.z.berger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bacon: install shell completions
Date: Wed, 05 Mar 2025 05:41:07 +0000
Message-ID: <387189.patch.eb833bebe377@nixpkgs.nixlore.dev>
In-Reply-To: <387189@nixpkgs.nixlore.dev>
References: <387189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387189/commits/eb833bebe3779e3a4f058c303a80a8bdf70491ae
X-GitHub-Login: bryceberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bacon/package.nix | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bacon/package.nix b/pkgs/by-name/ba/bacon/package.nix
index 337f7e8a6aaa..5eee447e708f 100644
--- a/pkgs/by-name/ba/bacon/package.nix
+++ b/pkgs/by-name/ba/bacon/package.nix
@@ -3,10 +3,12 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
+  installShellFiles,
   pkg-config,
   alsa-lib,
   versionCheckHook,
   bacon,
+  buildPackages,
   nix-update-script,
 
   withSound ? false,
@@ -41,9 +43,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "sound"
   ];
 
-  nativeBuildInputs = lib.optionals withSound [
-    pkg-config
-  ];
+  nativeBuildInputs =
+    [
+      installShellFiles
+    ]
+    ++ lib.optionals withSound [
+      pkg-config
+    ];
 
   buildInputs = lib.optionals withSound soundDependencies;
 
@@ -51,6 +57,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   versionCheckProgramArg = [ "--version" ];
   doInstallCheck = true;
 
+  postInstall =
+    let
+      bacon = "${stdenv.hostPlatform.emulator buildPackages} $out/bin/bacon";
+    in
+    lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) ''
+      installShellCompletion --cmd bacon \
+        --bash <(COMPLETE=bash ${bacon}) \
+        --fish <(COMPLETE=fish ${bacon}) \
+        --zsh <(COMPLETE=zsh ${bacon})
+    '';
+
   passthru = {
     tests = {
       withSound = bacon.override { withSound = true; };
