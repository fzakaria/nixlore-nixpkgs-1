From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] argc: support cross-compilation
Date: Sun, 21 Apr 2024 12:47:09 +0000
Message-ID: <305729.patch.60949c89cd88@nixpkgs.nixlore.dev>
In-Reply-To: <305729@nixpkgs.nixlore.dev>
References: <305729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305729/commits/60949c89cd88cc104a794e6a39dd89ff8593d8c5
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use native argc to generate shell completion files
when "$out/bin/argc" cannot be executed on the build platform.
---
 pkgs/by-name/ar/argc/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
index 6f62160048b9..dc7d565d93e1 100644
--- a/pkgs/by-name/ar/argc/package.nix
+++ b/pkgs/by-name/ar/argc/package.nix
@@ -1,10 +1,15 @@
 {
   lib,
+  buildPackages,
   rustPlatform,
+  stdenv,
   fetchFromGitHub,
   installShellFiles,
 }:
 
+let
+  canExecuteHost = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+in
 rustPlatform.buildRustPackage rec {
   pname = "argc";
   version = "1.14.0";
@@ -18,15 +23,19 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-D1T9FWTvwKtAYoqFlR2OmLRLGWhPJ9D8J7lq/QKcBoM=";
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [ installShellFiles ] ++ lib.optional (!canExecuteHost) buildPackages.argc;
 
   postInstall = ''
+    ARGC=${if canExecuteHost then ''''${!outputBin}/bin/argc'' else "argc"}
+
     installShellCompletion --cmd argc \
-      --bash <($out/bin/argc --argc-completions bash) \
-      --fish <($out/bin/argc --argc-completions fish) \
-      --zsh <($out/bin/argc --argc-completions zsh)
+      --bash <("$ARGC" --argc-completions bash) \
+      --fish <("$ARGC" --argc-completions fish) \
+      --zsh <("$ARGC" --argc-completions zsh)
   '';
 
+  disallowedReferences = lib.optional (!canExecuteHost) buildPackages.argc;
+
   meta = with lib; {
     description = "Command-line options, arguments and sub-commands parser for bash";
     mainProgram = "argc";
