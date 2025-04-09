From: "Axel Karjalainen" <axel@axka.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-prole: add shell completions
Date: Wed, 09 Apr 2025 22:30:49 +0000
Message-ID: <397508.patch.298aa40f23f2@nixpkgs.nixlore.dev>
In-Reply-To: <397508@nixpkgs.nixlore.dev>
References: <397508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397508/commits/298aa40f23f245267008d38ba0dbb026f7e20dbd
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-prole/package.nix | 26 ++++++++++++++++++++++++--
 1 file changed, 24 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git-prole/package.nix b/pkgs/by-name/gi/git-prole/package.nix
index dcb17af0894b..ce67f6958484 100644
--- a/pkgs/by-name/gi/git-prole/package.nix
+++ b/pkgs/by-name/gi/git-prole/package.nix
@@ -1,12 +1,16 @@
 {
   lib,
+  stdenv,
+  buildPackages,
   fetchFromGitHub,
   rustPlatform,
   git,
-  bash,
   nix-update-script,
+  installShellFiles,
 }:
 let
+  emulatorAvailable = stdenv.hostPlatform.emulatorAvailable buildPackages;
+  emulator = stdenv.hostPlatform.emulator buildPackages;
   version = "0.5.3";
 in
 rustPlatform.buildRustPackage {
@@ -20,14 +24,32 @@ rustPlatform.buildRustPackage {
     hash = "sha256-QwLkByC8gdAnt6geZS285ErdH8nfV3vsWjMF4hTzq9Y=";
   };
 
+  buildFeatures = [ "clap_mangen" ];
+
   useFetchCargoVendor = true;
   cargoHash = "sha256-qghc8HtJfpTYXAwC2xjq8lLlCu419Ttnu/AYapkAulI=";
 
   nativeCheckInputs = [
     git
-    bash
   ];
 
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString emulatorAvailable ''
+    manpages=$(mktemp -d)
+    ${emulator} $out/bin/git-prole manpages "$manpages"
+    for manpage in "$manpages"/*; do
+      installManPage "$manpage"
+    done
+
+    installShellCompletion --cmd git-prole \
+      --bash <(${emulator} $out/bin/git-prole completions bash) \
+      --fish <(${emulator} $out/bin/git-prole completions fish) \
+      --zsh <(${emulator} $out/bin/git-prole completions zsh)
+  '';
+
   meta = {
     homepage = "https://github.com/9999years/git-prole";
     changelog = "https://github.com/9999years/git-prole/releases/tag/v${version}";
