From: "James Ward" <james@jamesward.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amazon-q-cli: 1.9.1 -> 1.10.0
Date: Fri, 16 May 2025 05:48:35 +0000
Message-ID: <407535.patch.705f0cab4a96@nixpkgs.nixlore.dev>
In-Reply-To: <407535@nixpkgs.nixlore.dev>
References: <407535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407535/commits/705f0cab4a962ca6cc171018299bd153a41ad239
X-GitHub-Login: jamesward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amazon-q-cli/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/am/amazon-q-cli/package.nix b/pkgs/by-name/am/amazon-q-cli/package.nix
index 32bd757e68a3..5e6e66dee31d 100644
--- a/pkgs/by-name/am/amazon-q-cli/package.nix
+++ b/pkgs/by-name/am/amazon-q-cli/package.nix
@@ -8,22 +8,22 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "amazon-q-cli";
-  version = "1.9.1";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "amazon-q-developer-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BiVCiMBL5LLm8RYw58u6P7yqQq9XnN8b6fTbxNE2QsA=";
+    hash = "sha256-X1L3Nrzchp8yuGGBwwLQ4ZE41GKH3pFR2CX77TYYhNo=";
   };
 
   useFetchCargoVendor = true;
 
-  cargoHash = "sha256-7zUgWLGTZx3Ex7RYxb3eZimWdy6AxkNwpCDUwiAr2JE=";
+  cargoHash = "sha256-qtQ+e0NRzzGn0s2zpnMNUv7JdQDuImMfyC0C/QZrpjU=";
 
   cargoBuildFlags = [
     "-p"
-    "q_cli"
+    "chat_cli"
   ];
 
   nativeBuildInputs = [
@@ -31,12 +31,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postInstall = ''
-    install -m 0755 $out/bin/q_cli $out/bin/amazon-q
+    install -m 0755 $out/bin/chat_cli $out/bin/amazon-q
   '';
 
   cargoTestFlags = [
     "-p"
-    "q_cli"
+    "chat_cli"
   ];
 
   # skip integration tests that have external dependencies
@@ -60,6 +60,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=init_lint_zsh_post_zshrc"
     "--skip=init_lint_zsh_pre_zprofile"
     "--skip=init_lint_zsh_pre_zshrc"
+    "--skip=telemetry::cognito::test::pools"
   ];
 
   doInstallCheck = true;
