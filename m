From: "David Calavera" <david.calavera@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-lambda: 1.4.0 -> 1.5.0
Date: Thu, 07 Nov 2024 23:31:03 +0000
Message-ID: <354354.patch.ffdc305e978d@nixpkgs.nixlore.dev>
In-Reply-To: <354354@nixpkgs.nixlore.dev>
References: <354354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354354/commits/ffdc305e978d3c563f395102d814758baa1c69b2
X-GitHub-Login: calavera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/rust/cargo-lambda/default.nix       | 36 +++++--------------
 1 file changed, 8 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/tools/rust/cargo-lambda/default.nix b/pkgs/development/tools/rust/cargo-lambda/default.nix
index b63c9e43b415..c66e39c01baa 100644
--- a/pkgs/development/tools/rust/cargo-lambda/default.nix
+++ b/pkgs/development/tools/rust/cargo-lambda/default.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "cargo-lambda";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-QTFIFD04pAcNgj+ktY8WP0ScDmSy6mNlhfiXAabMlGE=";
+    hash = "sha256-58kVtwBZEAlv9eVesqmWMZ+KxAwEiGMm8mCf9X5tPMI=";
   };
 
-  cargoHash = "sha256-1/+bkxEpIvaJBJatqpX186MHKOdLO8Jiw8NEnyr9ctg=";
+  cargoHash = "sha256-DoMIVpYtEHvYSW2THpZFdhoFI0zjC70hYnwnzGwkJ4Q=";
 
   nativeCheckInputs = [ cacert ];
 
@@ -43,36 +43,16 @@ rustPlatform.buildRustPackage rec {
     ];
 
   checkFlags = [
-    # Disabled because they access the network.
-    "--skip=test_build_basic_extension"
-    "--skip=test_build_basic_function"
-    "--skip=test_build_basic_zip_extension"
-    "--skip=test_build_basic_zip_function"
-    "--skip=test_build_event_type_function"
-    "--skip=test_build_http_feature_function"
-    "--skip=test_build_http_function"
-    "--skip=test_build_internal_zip_extension"
-    "--skip=test_build_logs_extension"
-    "--skip=test_build_telemetry_extension"
-    "--skip=test_build_zip_workspace"
+    # Tests disabled because they access the network.
     "--skip=test_download_example"
-    "--skip=test_init_subcommand"
-    "--skip=test_init_subcommand_without_override"
-    "--skip=test_build_example"
-    "--skip=test_deploy_workspace"
-    "--skip=test_add_files"
-    "--skip=test_consistent_hash"
-    "--skip=test_create_binary_archive_from_target"
-    "--skip=test_create_binary_archive_with_base_path"
-    "--skip=test_zip_extension"
-    "--skip=test_zip_funcion"
-    "--skip=test_zip_funcion_with_files"
-    "--skip=test_zip_internal_extension"
   ];
 
-  # remove date from version output to make reproducible
+  # Remove files that don't make builds reproducible:
+  # - Remove build.rs file that adds the build date to the version.
+  # - Remove cargo_lambda.rs that contains tests that reach the network.
   postPatch = ''
     rm crates/cargo-lambda-cli/build.rs
+    rm crates/cargo-lambda-cli/tests/cargo_lambda.rs
   '';
 
   postInstall = ''
