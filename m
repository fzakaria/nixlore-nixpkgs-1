From: "Roman Zakirzyanov" <roman3pm@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yara-x: build and install C library
Date: Thu, 13 Feb 2025 16:42:03 +0000
Message-ID: <381813.patch.5030b608603f@nixpkgs.nixlore.dev>
In-Reply-To: <381813@nixpkgs.nixlore.dev>
References: <381813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381813/commits/5030b608603fc6f4a98d79ca7ba251baac70f85a
X-GitHub-Login: roman3pm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yara-x/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ya/yara-x/package.nix b/pkgs/by-name/ya/yara-x/package.nix
index 21a7691b670a..4d6766cb0b5d 100644
--- a/pkgs/by-name/ya/yara-x/package.nix
+++ b/pkgs/by-name/ya/yara-x/package.nix
@@ -1,9 +1,11 @@
 {
   lib,
+  rust,
   stdenv,
   fetchFromGitHub,
   rustPlatform,
   installShellFiles,
+  cargo-c,
   testers,
   yara-x,
 }:
@@ -24,15 +26,24 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     installShellFiles
+    cargo-c
   ];
 
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd yr \
-      --bash <($out/bin/yr completion bash) \
-      --fish <($out/bin/yr completion fish) \
-      --zsh <($out/bin/yr completion zsh)
+  postBuild = ''
+    ${rust.envVars.setEnv} cargo cbuild --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
   '';
 
+  postInstall =
+    ''
+      ${rust.envVars.setEnv} cargo cinstall --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd yr \
+        --bash <($out/bin/yr completion bash) \
+        --fish <($out/bin/yr completion fish) \
+        --zsh <($out/bin/yr completion zsh)
+    '';
+
   passthru.tests.version = testers.testVersion {
     package = yara-x;
   };
