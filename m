From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] moon: add shell completions
Date: Sun, 20 Apr 2025 05:04:34 +0000
Message-ID: <400259.patch.0790ac9ce71f@nixpkgs.nixlore.dev>
In-Reply-To: <400259@nixpkgs.nixlore.dev>
References: <400259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400259/commits/0790ac9ce71f2ecab724d1c086da69b028ba81c5
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moon/package.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
index fb03e24b85e5..7dcaa8428fa2 100644
--- a/pkgs/by-name/mo/moon/package.nix
+++ b/pkgs/by-name/mo/moon/package.nix
@@ -1,11 +1,14 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   openssl,
   pkg-config,
   versionCheckHook,
   nix-update-script,
+  installShellFiles,
+  buildPackages,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -27,7 +30,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   buildInputs = [ openssl ];
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+    let
+      emulator = stdenv.hostPlatform.emulator buildPackages;
+    in
+    ''
+      installShellCompletion --cmd moon \
+        --bash <(${emulator} $out/bin/moon completions --shell bash) \
+        --fish <(${emulator} $out/bin/moon completions --shell fish) \
+        --zsh <(${emulator} $out/bin/moon completions --shell zsh)
+    ''
+  );
 
   # Some tests fail, because test using internet connection and install NodeJS by example
   doCheck = false;
