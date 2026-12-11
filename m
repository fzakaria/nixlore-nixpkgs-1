From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "[Backport release-26.05] colmena: 0.4.0 -> 0.5.0"
Date: Fri, 11 Dec 2026 21:46:21 +0000
Message-ID: <601040.patch.f13c8d284c21@nixpkgs.nixlore.dev>
In-Reply-To: <601040@nixpkgs.nixlore.dev>
References: <601040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601040/commits/f13c8d284c212fe04d7773e7aeace9207a3e2dfe
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colmena/package.nix           | 45 ++++++++++++-------
 pkgs/tools/package-management/lix/default.nix |  1 +
 2 files changed, 31 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/co/colmena/package.nix b/pkgs/by-name/co/colmena/package.nix
index 1644abc7ca8d..5356f46f5f8a 100644
--- a/pkgs/by-name/co/colmena/package.nix
+++ b/pkgs/by-name/co/colmena/package.nix
@@ -1,16 +1,19 @@
 {
-  lib,
   stdenv,
+  lib,
+  fetchpatch,
   rustPlatform,
   fetchFromGitHub,
   installShellFiles,
-  versionCheckHook,
+  makeBinaryWrapper,
   nix-eval-jobs,
+  nix,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "colmena";
-  version = "0.5.0";
+  version = "0.4.0";
 
   __structuredAttrs = true;
 
@@ -18,25 +21,40 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "nix-community";
     repo = "colmena";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YkaWZQV/OO4ZEmin+RHZ/6qFfBah/qSSXduTQMZTNR0=";
+    hash = "sha256-01bfuSY4gnshhtqA1EJCw2CMsKkAx+dHS+sEpQ2+EAQ=";
   };
 
-  cargoHash = "sha256-4Pwql4jz8nP9jOcppSoCEXryT9gN/ZWXFtzvcrjZYVA=";
+  cargoHash = "sha256-2OLApLD/04etEeTxv03p0cx8O4O51iGiBQTIG/iOIkU=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeBinaryWrapper
+  ];
 
   buildInputs = [ nix-eval-jobs ];
-  env.NIX_EVAL_JOBS = lib.getExe nix-eval-jobs;
 
-  nativeBuildInputs = [ installShellFiles ];
+  env.NIX_EVAL_JOBS = "${nix-eval-jobs}/bin/nix-eval-jobs";
+
+  patches = [
+    # Fixes nix 2.24 compat: https://github.com/zhaofengli/colmena/pull/233
+    (fetchpatch {
+      url = "https://github.com/nix-community/colmena/commit/00fd486d49170b1304c67381b3096e55d4cdc76f.patch";
+      hash = "sha256-uwL3u0gO708bzV2NV8sTt10WHaCL3HykJNqSZNp9EtA=";
+    })
+  ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd colmena \
       --bash <($out/bin/colmena gen-completions bash) \
-      --fish <($out/bin/colmena gen-completions fish) \
-      --zsh <($out/bin/colmena gen-completions zsh)
+      --zsh <($out/bin/colmena gen-completions zsh) \
+      --fish <($out/bin/colmena gen-completions fish)
+
+    wrapProgram $out/bin/colmena \
+      --prefix PATH ":" "${lib.makeBinPath [ nix ]}"
   '';
 
-  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
 
   # Recursive Nix is not stable yet
   doCheck = false;
@@ -56,13 +74,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Simple, stateless NixOS deployment tool";
     homepage = "https://colmena.cli.rs/${finalAttrs.passthru.apiVersion}";
-    downloadPage = "https://github.com/nix-community/colmena";
+    downloadPage = "https://github.com/nix-community/colmena/";
     changelog = "https://github.com/nix-community/colmena/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      stepbrobd
-      zhaofengli
-    ];
+    maintainers = with lib.maintainers; [ zhaofengli ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "colmena";
   };
diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 9152ae920ffc..4a10ab257d00 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -150,6 +150,7 @@ let
           };
 
           colmena = colmena.override {
+            nix = self.lix;
             inherit (self) nix-eval-jobs;
           };
 
