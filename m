From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ente-cli: use finalAttrs pattern
Date: Thu, 17 Apr 2025 19:46:12 +0000
Message-ID: <399553.patch.ec76c85c1130@nixpkgs.nixlore.dev>
In-Reply-To: <399553@nixpkgs.nixlore.dev>
References: <399553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399553/commits/ec76c85c1130402a6b3199fd3afb0036463f1d68
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/ente-cli/package.nix | 40 +++++++++++++---------------
 1 file changed, 19 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/en/ente-cli/package.nix b/pkgs/by-name/en/ente-cli/package.nix
index 0f89c077239b..05d8ea33570c 100644
--- a/pkgs/by-name/en/ente-cli/package.nix
+++ b/pkgs/by-name/en/ente-cli/package.nix
@@ -1,26 +1,21 @@
 {
   lib,
   buildGoModule,
-  ente-cli,
   fetchFromGitHub,
   installShellFiles,
   nix-update-script,
   stdenv,
   testers,
 }:
-let
-  version = "0.2.3";
 
-  canExecute = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-in
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "ente-cli";
-  inherit version;
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "ente-io";
     repo = "ente";
-    tag = "cli-v${version}";
+    tag = "cli-v${finalAttrs.version}";
     hash = "sha256-qKMFoNtD5gH0Y+asD0LR5d3mxGpr2qVWXIUzJTSezeI=";
     sparseCheckout = [ "cli" ];
   };
@@ -34,7 +29,7 @@ buildGoModule {
   ldflags = [
     "-s"
     "-w"
-    "-X main.AppVersion=cli-v${version}"
+    "-X main.AppVersion=cli-v${finalAttrs.version}"
   ];
 
   nativeBuildInputs = [ installShellFiles ];
@@ -50,27 +45,30 @@ buildGoModule {
     # also guarding with `isLinux` because ENTE_CLI_SECRETS_PATH doesn't help on darwin:
     # > error setting password in keyring: exit status 195
     #
-    + lib.optionalString (stdenv.buildPlatform.isLinux && canExecute) ''
-      export ENTE_CLI_CONFIG_PATH=$TMP
-      export ENTE_CLI_SECRETS_PATH=$TMP/secrets
+    +
+      lib.optionalString
+        (stdenv.buildPlatform.isLinux && stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+        ''
+          export ENTE_CLI_CONFIG_PATH=$TMP
+          export ENTE_CLI_SECRETS_PATH=$TMP/secrets
 
-      installShellCompletion --cmd ente \
-        --bash <($out/bin/ente completion bash) \
-        --fish <($out/bin/ente completion fish) \
-        --zsh <($out/bin/ente completion zsh)
-    '';
+          installShellCompletion --cmd ente \
+            --bash <($out/bin/ente completion bash) \
+            --fish <($out/bin/ente completion fish) \
+            --zsh <($out/bin/ente completion zsh)
+        '';
 
   passthru = {
     # only works on linux, see comment above about ENTE_CLI_SECRETS_PATH on darwin
     tests.version = lib.optionalAttrs stdenv.hostPlatform.isLinux (
       testers.testVersion {
-        package = ente-cli;
+        package = finalAttrs.finalPackage;
         command = ''
           env ENTE_CLI_CONFIG_PATH=$TMP \
               ENTE_CLI_SECRETS_PATH=$TMP/secrets \
               ente version
         '';
-        version = "Version cli-v${ente-cli.version}";
+        version = "Version cli-v${finalAttrs.version}";
       }
     );
     updateScript = nix-update-script {
@@ -87,11 +85,11 @@ buildGoModule {
       The Ente CLI is a Command Line Utility for exporting data from Ente. It also does a few more things, for example, you can use it to decrypting the export from Ente Auth.
     '';
     homepage = "https://github.com/ente-io/ente/tree/main/cli#readme";
-    changelog = "https://github.com/ente-io/ente/releases/tag/cli-v${version}";
+    changelog = "https://github.com/ente-io/ente/releases/tag/cli-v${finalAttrs.version}";
     license = lib.licenses.agpl3Only;
     maintainers = [
       lib.maintainers.zi3m5f
     ];
     mainProgram = "ente";
   };
-}
+})
