From: "ede1998" <online@erik-hennig.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rip2: Add shell completions
Date: Mon, 11 Nov 2024 16:59:09 +0000
Message-ID: <355234.patch.870ce837c555@nixpkgs.nixlore.dev>
In-Reply-To: <355234@nixpkgs.nixlore.dev>
References: <355234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355234/commits/870ce837c5552ec92e662b1a2bf7ea0e2235f1d4
X-GitHub-Login: ede1998
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rip2/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ri/rip2/package.nix b/pkgs/by-name/ri/rip2/package.nix
index eba6c5f81484..c14b829c510b 100644
--- a/pkgs/by-name/ri/rip2/package.nix
+++ b/pkgs/by-name/ri/rip2/package.nix
@@ -3,6 +3,8 @@
   rustPlatform,
   fetchFromGitHub,
   versionCheckHook,
+  installShellFiles,
+  stdenv,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -18,6 +20,8 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-l6rbeiyIsr1csBcp+428TpQYSs9RvfJutGoL/wtSGR8=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
   # TODO: Unsure why this test fails, but not a major issue so
   #       skipping for now.
   checkFlags = [ "--skip=test_filetypes::file_type_3___fifo__" ];
@@ -25,6 +29,12 @@ rustPlatform.buildRustPackage rec {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = "${placeholder "out"}/bin/rip";
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd rip \
+      --bash <($out/bin/rip completions bash) \
+      --fish <($out/bin/rip completions fish) \
+      --zsh <($out/bin/rip completions zsh)
+  '';
 
   meta = {
     description = "Safe and ergonomic alternative to rm";
