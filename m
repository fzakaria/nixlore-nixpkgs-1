From: "Florian Sanders" <florian.sanders@clever-cloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix/clever-tools: missing argument for autocomplete scripts
Date: Wed, 10 Jul 2024 06:37:44 +0000
Message-ID: <326039.patch.99bdaf23c529@nixpkgs.nixlore.dev>
In-Reply-To: <326039@nixpkgs.nixlore.dev>
References: <326039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326039/commits/99bdaf23c529dec98d62efdf2ed4e214b4f442c2
X-GitHub-Login: florian-sanders-cc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #326039
---
 pkgs/by-name/cl/clever-tools/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clever-tools/package.nix b/pkgs/by-name/cl/clever-tools/package.nix
index f70e84523d44..b1dcca9abf2d 100644
--- a/pkgs/by-name/cl/clever-tools/package.nix
+++ b/pkgs/by-name/cl/clever-tools/package.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , nodejs_18
 , installShellFiles
+, stdenv
 }:
 
 buildNpmPackage rec {
@@ -25,10 +26,10 @@ buildNpmPackage rec {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  postInstall = ''
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd clever \
-      --bash <($out/bin/clever --bash-autocomplete-script) \
-      --zsh <($out/bin/clever --zsh-autocomplete-script)
+      --bash <($out/bin/clever --bash-autocomplete-script $out/bin/clever) \
+      --zsh <($out/bin/clever --zsh-autocomplete-script $out/bin/clever)
     rm $out/bin/install-clever-completion
     rm $out/bin/uninstall-clever-completion
   '';
