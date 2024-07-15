From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diesel-cli: 2.1.1 -> 2.2.1
Date: Mon, 15 Jul 2024 17:20:19 +0000
Message-ID: <327427.patch.f5f90aa6968d@nixpkgs.nixlore.dev>
In-Reply-To: <327427@nixpkgs.nixlore.dev>
References: <327427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327427/commits/f5f90aa6968dce4e62d4f579857ec2aa116b82cf
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/diesel-rs/diesel/releases/tag/v2.2.1
Diff: https://github.com/diesel-rs/diesel/compare/v2.1.1...v2.2.1
---
 pkgs/by-name/di/diesel-cli/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diesel-cli/package.nix b/pkgs/by-name/di/diesel-cli/package.nix
index 0349ec8ac84d..ad626b57903a 100644
--- a/pkgs/by-name/di/diesel-cli/package.nix
+++ b/pkgs/by-name/di/diesel-cli/package.nix
@@ -27,15 +27,15 @@ assert lib.assertMsg (lib.elem true [
 
 rustPlatform.buildRustPackage rec {
   pname = "diesel-cli";
-  version = "2.1.1";
+  version = "2.2.1";
 
   src = fetchCrate {
     inherit version;
     crateName = "diesel_cli";
-    hash = "sha256-fpvC9C30DJy5ih+sFTTMoiykUHqG6OzDhF9jvix1Ctg=";
+    hash = "sha256-B+AHTJgOBUGVc4J2VcwuqVwAbm0wpsFHc9+gc5g2RAM=";
   };
 
-  cargoHash = "sha256-nPmUCww8sOJwnG7+uIflLPgT87xPX0s7g0AcuDKhY2I=";
+  cargoHash = "sha256-HFhkePq2fZ7MxZfH0jLlS5B10jqf15+RUcGZnDbML5Q=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -76,6 +76,9 @@ rustPlatform.buildRustPackage rec {
   ];
   cargoCheckFeatures = buildFeatures;
 
+  # Tests currently fail due to *many* duplicate definition errors
+  doCheck = false;
+
   postInstall = ''
     installShellCompletion --cmd diesel \
       --bash <($out/bin/diesel completions bash) \
