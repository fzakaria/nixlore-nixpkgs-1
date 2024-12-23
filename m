From: "Sander" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] devenv: drop old macOS SDK pattern
Date: Mon, 23 Dec 2024 06:41:07 +0000
Message-ID: <367567.patch.aa9162f52708@nixpkgs.nixlore.dev>
In-Reply-To: <367567@nixpkgs.nixlore.dev>
References: <367567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367567/commits/aa9162f52708fc7e4babd3bb474c3e8ea892e6a3
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devenv/package.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index 1afb85d7faf5..3c90266f3e87 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -1,13 +1,11 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   makeBinaryWrapper,
   installShellFiles,
   rustPlatform,
   testers,
   cachix,
-  darwin,
   sqlx-cli,
   nixVersions,
   openssl,
@@ -63,11 +61,7 @@ rustPlatform.buildRustPackage {
     sqlx-cli
   ];
 
-  buildInputs =
-    [ openssl ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.apple_sdk.frameworks.SystemConfiguration
-    ];
+  buildInputs = [ openssl ];
 
   postInstall =
     let
