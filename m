From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flak-edit: Add nix-update-script
Date: Sun, 26 Jan 2025 12:06:56 +0000
Message-ID: <376948.patch.9d26ad1e6520@nixpkgs.nixlore.dev>
In-Reply-To: <376948@nixpkgs.nixlore.dev>
References: <376948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376948/commits/9d26ad1e6520485d09f5667169edc2560a35669f
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flake-edit/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flake-edit/package.nix b/pkgs/by-name/fl/flake-edit/package.nix
index c4517864c37d..62d015dc2166 100644
--- a/pkgs/by-name/fl/flake-edit/package.nix
+++ b/pkgs/by-name/fl/flake-edit/package.nix
@@ -6,6 +6,7 @@
   openssl,
   stdenv,
   installShellFiles,
+  nix-update-script,
   darwin,
 }:
 
@@ -28,9 +29,7 @@ rustPlatform.buildRustPackage rec {
   ];
 
   buildInputs =
-    [
-      openssl
-    ]
+    [ openssl ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       darwin.apple_sdk.frameworks.Security
       darwin.apple_sdk.frameworks.SystemConfiguration
@@ -46,6 +45,8 @@ rustPlatform.buildRustPackage rec {
     installShellCompletion --zsh --name _flake-edit target/assets/_flake-edit
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Edit your flake inputs with ease";
     homepage = "https://github.com/a-kenji/flake-edit";
