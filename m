From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanche-cli: init at 1.9.2
Date: Sun, 06 Jul 2025 04:51:25 +0000
Message-ID: <420680.c3040859391@nixpkgs.nixlore.dev>
In-Reply-To: <420680@nixpkgs.nixlore.dev>
References: <420680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420680#issuecomment-3040859391
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/by-name/av/avalanche-cli/package.nix b/pkgs/by-name/av/avalanche-cli/package.nix
index 69719593b5d5..281ea1a968b2 100644
--- a/pkgs/by-name/av/avalanche-cli/package.nix
+++ b/pkgs/by-name/av/avalanche-cli/package.nix
@@ -1,14 +1,16 @@
 {
+  lib,
+  blst,
+  libusb1,
   stdenv,
   buildPackages,
-  fetchFromGitHub,
-  lib,
   buildGoModule,
+  fetchFromGitHub,
   versionCheckHook,
   installShellFiles,
+  makeWrapper,
+  writableTmpDirAsHomeHook,
   nix-update-script,
-  blst,
-  libusb1,
 }:
 buildGoModule (finalAttrs: {
   pname = "avalanche-cli";
@@ -25,6 +27,7 @@ buildGoModule (finalAttrs: {
   vendorHash = "sha256-F2prsymg2ean7Er/tTYVUrdyOdtMhxk5/pyOJzONrr8=";
 
   ldflags = [
+    "-s"
     "-X=github.com/ava-labs/avalanche-cli/cmd.Version=${finalAttrs.version}"
   ];
 
@@ -33,31 +36,34 @@ buildGoModule (finalAttrs: {
     libusb1
   ];
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+    writableTmpDirAsHomeHook
+  ];
 
   patches = [ ./skip_min_version_check.patch ];
 
-  postInstall = ''
-    mv $out/bin/avalanche-cli $out/bin/avalanche
-
-    ${lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
-      let
-        emulator = stdenv.hostPlatform.emulator buildPackages;
-      in
-      ''
-        export HOME=$(mktemp -d)
-        mkdir $HOME/.avalanche-cli
-        echo "{ }" > $HOME/.avalanche-cli/config.json
+  postInstall =
+    let
+      exe =
+        if stdenv.buildPlatform.canExecute stdenv.hostPlatform then
+          "$out/bin/avalanche"
+        else
+          lib.getExe buildPackages.avalanche-cli;
+    in
+    ''
+      mv $out/bin/avalanche-cli $out/bin/avalanche
+      wrapProgram $out/bin/avalanche --add-flags "--skip-update-check"
 
-        avalanche_cmd="${emulator} $out/bin/avalanche --skip-update-check"
+      mkdir $HOME/.avalanche-cli
+      echo "{ }" > $HOME/.avalanche-cli/config.json
 
-        installShellCompletion --cmd avalanche \
-          --bash <($avalanche_cmd completion bash) \
-          --fish <($avalanche_cmd completion fish) \
-          --zsh <($avalanche_cmd completion zsh)
-      ''
-    )}
-  '';
+      installShellCompletion --cmd avalanche \
+        --bash <(${exe} completion bash) \
+        --fish <(${exe} completion fish) \
+        --zsh <(${exe} completion zsh)
+    '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;

```
1. using emulator to install shell completions and/or manpages is not advised any more, https://github.com/NixOS/nixpkgs/issues/308283#issuecomment-2443991607
  To test this build `nix build -f . pkgsCross.aarch64-multiplatform.avalanche-cli --arg config '{allowUnfree = true;}'`
3. and `-s` to strip the output binary.
4. and I created a wrapper which disables update checks entirely for the end user. Feel free to ignore this part if you think otherwise.
