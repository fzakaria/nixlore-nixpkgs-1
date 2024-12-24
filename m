From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uv: use stdenv.hostPlatform.emulator to generate the shell completion unconditionally
Date: Tue, 24 Dec 2024 08:47:27 +0000
Message-ID: <367851.patch.023eba06340a@nixpkgs.nixlore.dev>
In-Reply-To: <367851@nixpkgs.nixlore.dev>
References: <367851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367851/commits/023eba06340a7e994253887e5207dfb8f35a3cc3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uv/uv/package.nix | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index a84105107687..800df5d9e4da 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -1,11 +1,15 @@
 {
   lib,
   stdenv,
-  cmake,
+  rustPlatform,
   fetchFromGitHub,
+
+  # nativeBuildInputs
+  cmake,
   installShellFiles,
   pkg-config,
-  rustPlatform,
+
+  buildPackages,
   versionCheckHook,
   python3Packages,
   nix-update-script,
@@ -41,13 +45,16 @@ rustPlatform.buildRustPackage rec {
   # Tests require python3
   doCheck = false;
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    export HOME=$TMPDIR
-    installShellCompletion --cmd uv \
-      --bash <($out/bin/uv --generate-shell-completion bash) \
-      --fish <($out/bin/uv --generate-shell-completion fish) \
-      --zsh <($out/bin/uv --generate-shell-completion zsh)
-  '';
+  postInstall =
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      installShellCompletion --cmd uv \
+        --bash <(${emulator} $out/bin/uv generate-shell-completion bash) \
+        --fish <(${emulator} $out/bin/uv generate-shell-completion fish) \
+        --zsh <(${emulator} $out/bin/uv generate-shell-completion zsh)
+    '';
 
   nativeInstallCheckInputs = [
     versionCheckHook
