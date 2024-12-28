From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] cargo-semver-checks: 0.34.0 -> 0.38.0
Date: Sat, 28 Dec 2024 17:05:12 +0000
Message-ID: <368864.patch.64674918d88d@nixpkgs.nixlore.dev>
In-Reply-To: <368864@nixpkgs.nixlore.dev>
References: <368864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368864/commits/64674918d88d19783d820674681c03f8ad846daf
X-GitHub-Login: IliyanKostov9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/cargo-semver-checks/package.nix        | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-semver-checks/package.nix b/pkgs/by-name/ca/cargo-semver-checks/package.nix
index b01afc4e4bd3..5b6c36a5ec8b 100644
--- a/pkgs/by-name/ca/cargo-semver-checks/package.nix
+++ b/pkgs/by-name/ca/cargo-semver-checks/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-semver-checks";
-  version = "0.34.0";
+  version = "0.38.0";
 
   src = fetchFromGitHub {
     owner = "obi1kenobi";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-U7ykTLEuREe2GTVswcAw3R3h4zbkWxuI2dt/2689xSA=";
+    hash = "sha256-IcKjiKFvkFvu8+LFCAmm39AGUaUdK8zhtNzzSb8VPE0=";
   };
 
-  cargoHash = "sha256-NoxYHwY5XpRiqrOjQsaSWQCXFalNAS9SchaKwHbB2uU=";
+  cargoHash = "sha256-QfJ7QnGKmbrGDwYtVyAJNNGoAukD97/tmCwAROvWBIg=";
 
   nativeBuildInputs = [
     cmake
@@ -37,15 +37,20 @@ rustPlatform.buildRustPackage rec {
   checkFlags = [
     # requires internet access
     "--skip=detects_target_dependencies"
+    "--skip=query::tests_lints::feature_missing"
   ];
 
   preCheck = ''
+    # requires internet access
+    rm -r test_crates/feature_missing
+
     patchShebangs scripts/regenerate_test_rustdocs.sh
-    substituteInPlace scripts/regenerate_test_rustdocs.sh \
-      --replace-fail \
-        'TOPLEVEL="$(git rev-parse --show-toplevel)"' \
-        "TOPLEVEL=$PWD"
     scripts/regenerate_test_rustdocs.sh
+
+    substituteInPlace test_outputs/integration_snapshots__bugreport.snap \
+      --replace-fail \
+        'cargo-semver-checks [VERSION] ([HASH])' \
+        'cargo-semver-checks ${version}'
   '';
 
   meta = with lib; {
