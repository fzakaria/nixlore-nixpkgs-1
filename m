From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mistral-rs: 0.4.0 -> 0.5.0
Date: Mon, 24 Mar 2025 06:58:25 +0000
Message-ID: <392645.patch.e769a44cf493@nixpkgs.nixlore.dev>
In-Reply-To: <392645@nixpkgs.nixlore.dev>
References: <392645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392645/commits/e769a44cf4936c99f45617897d618620b47323d1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/EricLBuehler/mistral.rs/compare/refs/tags/v0.4.0...v0.5.0

Changelog: https://github.com/EricLBuehler/mistral.rs/releases/tag/v0.5.0
---
 pkgs/by-name/mi/mistral-rs/package.nix | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/mi/mistral-rs/package.nix b/pkgs/by-name/mi/mistral-rs/package.nix
index 9d643eb54e65..d7c5031b397d 100644
--- a/pkgs/by-name/mi/mistral-rs/package.nix
+++ b/pkgs/by-name/mi/mistral-rs/package.nix
@@ -68,25 +68,19 @@ let
     || (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64 && (acceleration == null));
 
 in
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mistral-rs";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "EricLBuehler";
     repo = "mistral.rs";
-    tag = "v${version}";
-    hash = "sha256-dsqW0XpZN2FGZlmNKgAEYGcdY5iGvRwNUko2OuU87Gw=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mkxgssJUBtM1DYOhFfj8YKlW61/gd0cgPtMze7YZ9L8=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-Fp/5xQ1ib2TTBSayxR5EDKkk7G+5c1QdnVW+kzcE5Jo=";
-
-  # Otherwise, fails with
-  # failed to get `anyhow` as a dependency of package
-  postPatch = ''
-    rm "$cargoDepsCopy"/llguidance-*/build.rs
-  '';
+  cargoHash = "sha256-YGGtS8gJJQKIgXxMWjO05ikSVdfVNs+cORbJ+Wf88y4=";
 
   nativeBuildInputs = [
     pkg-config
@@ -165,7 +159,7 @@ rustPlatform.buildRustPackage rec {
     versionCheckHook
   ];
   versionCheckProgram = "${placeholder "out"}/bin/mistralrs-server";
-  versionCheckProgramArg = [ "--version" ];
+  versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
   passthru = {
@@ -188,7 +182,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Blazingly fast LLM inference";
     homepage = "https://github.com/EricLBuehler/mistral.rs";
-    changelog = "https://github.com/EricLBuehler/mistral.rs/releases/tag/v${version}";
+    changelog = "https://github.com/EricLBuehler/mistral.rs/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "mistralrs-server";
@@ -203,4 +197,4 @@ rustPlatform.buildRustPackage rec {
         lib.platforms.unix;
     broken = mklSupport;
   };
-}
+})
