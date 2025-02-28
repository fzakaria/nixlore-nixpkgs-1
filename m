From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ast-grep: cleanup & fix on aarch64-linux
Date: Fri, 28 Feb 2025 22:43:38 +0000
Message-ID: <385922.patch.fcba706038d2@nixpkgs.nixlore.dev>
In-Reply-To: <385922@nixpkgs.nixlore.dev>
References: <385922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385922/commits/fcba706038d2c56296ff007f70a52478c79a4dd0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/ast-grep/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/as/ast-grep/package.nix b/pkgs/by-name/as/ast-grep/package.nix
index c309a816fc27..90afdd3ebe19 100644
--- a/pkgs/by-name/as/ast-grep/package.nix
+++ b/pkgs/by-name/as/ast-grep/package.nix
@@ -10,17 +10,22 @@
   enableLegacySg ? false,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ast-grep";
   version = "0.35.0";
 
   src = fetchFromGitHub {
     owner = "ast-grep";
     repo = "ast-grep";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-uiQYqVcSSQT32Vu8iE5ATIHFGDiyuxaQvg8hkBtB4DU=";
   };
 
+  # error: linker `aarch64-linux-gnu-gcc` not found
+  postPatch = ''
+    rm .cargo/config.toml
+  '';
+
   useFetchCargoVendor = true;
   cargoHash = "sha256-B/egtLMBrlLobB1m04L1NlNmZ6+DdQIV9Ae0LVPmO2Y=";
 
@@ -60,7 +65,7 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "ast-grep";
     description = "Fast and polyglot tool for code searching, linting, rewriting at large scale";
     homepage = "https://ast-grep.github.io/";
-    changelog = "https://github.com/ast-grep/ast-grep/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/ast-grep/ast-grep/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       xiaoxiangmoe
@@ -69,4 +74,4 @@ rustPlatform.buildRustPackage rec {
       cafkafk
     ];
   };
-}
+})
