From: "modderme123" <modderme123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxlint: 0.2.15 -> 0.4.4
Date: Tue, 14 May 2024 18:37:59 +0000
Message-ID: <311718.patch.d2f5c44564d5@nixpkgs.nixlore.dev>
In-Reply-To: <311718@nixpkgs.nixlore.dev>
References: <311718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311718/commits/d2f5c44564d5c43aa7920df15ed51f047f93faa9
X-GitHub-Login: milomg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/oxlint/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/oxlint/default.nix b/pkgs/development/tools/oxlint/default.nix
index d21488684f56..c8e68bb48f90 100644
--- a/pkgs/development/tools/oxlint/default.nix
+++ b/pkgs/development/tools/oxlint/default.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "oxlint";
-  version = "0.2.15";
+  version = "0.4.4";
 
   src = fetchFromGitHub {
     owner = "web-infra-dev";
     repo = "oxc";
     rev = "oxlint_v${version}";
-    hash = "sha256-hEN9TLIeAfMGO/PL5OcT7+H0dmoCtH+dcIEafpQ45UU=";
+    hash = "sha256-1am5USphPVvfI+haP50nFewcunlEHLxYvTE1547EVxQ=";
   };
 
-  cargoHash = "sha256-uChoDlU0tb52pBBEqmmwhCS83pykFRpXRFSuUGquHEQ=";
+  cargoHash = "sha256-+P/rpNxFFB8BDOWOcD71MdE9z++0g/USSmJS3rHi144=";
 
   buildInputs = [
     rust-jemalloc-sys
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage rec {
     darwin.apple_sdk.frameworks.Security
   ];
 
-  cargoBuildFlags = [ "--bin=oxlint" ];
+  cargoBuildFlags = [ "--bin oxlint --features allocator" ];
   cargoTestFlags = cargoBuildFlags;
 
   meta = with lib; {
