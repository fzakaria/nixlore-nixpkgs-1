From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] tuistash: add `versionCheckHook`
Date: Sat, 10 May 2025 16:40:11 +0000
Message-ID: <405939.patch.a9e0bfeb7d6d@nixpkgs.nixlore.dev>
In-Reply-To: <405939@nixpkgs.nixlore.dev>
References: <405939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405939/commits/a9e0bfeb7d6de0bb6f0d3a4fd6ef1b6c46cffbc8
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tu/tuistash/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/tu/tuistash/package.nix b/pkgs/by-name/tu/tuistash/package.nix
index fbcfdb3239b8..1863f041b585 100644
--- a/pkgs/by-name/tu/tuistash/package.nix
+++ b/pkgs/by-name/tu/tuistash/package.nix
@@ -3,6 +3,7 @@
   lib,
   nix-update-script,
   rustPlatform,
+  versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -18,6 +19,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-mLtzdWHC7HN+hju71WQQZ4nJDMzybEfjzckbfeu32Qo=";
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
