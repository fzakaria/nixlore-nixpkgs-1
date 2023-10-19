From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/28] tests.nixpkgs-check-by-name: Intermediate PackageNixNonExistent error
Date: Thu, 19 Oct 2023 01:06:06 +0000
Message-ID: <261939.patch.64f5eb616e67@nixpkgs.nixlore.dev>
In-Reply-To: <261939@nixpkgs.nixlore.dev>
References: <261939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261939/commits/64f5eb616e673babd2b54cc07394b04b22242493
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixpkgs-check-by-name/src/check_result.rs |  9 ++++++++
 .../nixpkgs-check-by-name/src/structure.rs    | 23 +++++++++++--------
 2 files changed, 22 insertions(+), 10 deletions(-)

diff --git a/pkgs/test/nixpkgs-check-by-name/src/check_result.rs b/pkgs/test/nixpkgs-check-by-name/src/check_result.rs
index 13d780cfd56e..882ad8c8e2ca 100644
--- a/pkgs/test/nixpkgs-check-by-name/src/check_result.rs
+++ b/pkgs/test/nixpkgs-check-by-name/src/check_result.rs
@@ -7,6 +7,9 @@ use std::io;
 use std::path::PathBuf;
 
 pub enum CheckError {
+    PackageNixNonExistent {
+        relative_package_dir: PathBuf,
+    },
     PackageNixDir {
         relative_package_dir: PathBuf,
     },
@@ -72,6 +75,12 @@ impl CheckError {
 impl fmt::Display for CheckError {
     fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
         match self {
+            CheckError::PackageNixNonExistent { relative_package_dir } =>
+                write!(
+                    f,
+                    "{}: Missing required \"{PACKAGE_NIX_FILENAME}\" file.",
+                    relative_package_dir.display(),
+                ),
             CheckError::PackageNixDir { relative_package_dir } =>
                 write!(
                     f,
diff --git a/pkgs/test/nixpkgs-check-by-name/src/structure.rs b/pkgs/test/nixpkgs-check-by-name/src/structure.rs
index 928d5ea088ec..5a60dc26954b 100644
--- a/pkgs/test/nixpkgs-check-by-name/src/structure.rs
+++ b/pkgs/test/nixpkgs-check-by-name/src/structure.rs
@@ -1,4 +1,4 @@
-use crate::check_result::{write_check_result, CheckError};
+use crate::check_result::{pass, write_check_result, CheckError};
 use crate::utils;
 use crate::utils::{ErrorWriter, BASE_SUBPATH, PACKAGE_NIX_FILENAME};
 use lazy_static::lazy_static;
@@ -126,18 +126,21 @@ impl Nixpkgs {
                 }
 
                 let package_nix_path = package_path.join(PACKAGE_NIX_FILENAME);
-                if !package_nix_path.exists() {
-                    error_writer.write(&format!(
-                        "{}: Missing required \"{PACKAGE_NIX_FILENAME}\" file.",
-                        relative_package_dir.display(),
-                    ))?;
+                let check_result = if !package_nix_path.exists() {
+                    CheckError::PackageNixNonExistent {
+                        relative_package_dir: relative_package_dir.clone(),
+                    }
+                    .into_result()
                 } else if package_nix_path.is_dir() {
-                    let check_result = CheckError::PackageNixDir {
+                    CheckError::PackageNixDir {
                         relative_package_dir: relative_package_dir.clone(),
                     }
-                    .into_result::<()>();
-                    write_check_result(error_writer, check_result)?;
-                }
+                    .into_result()
+                } else {
+                    pass(())
+                };
+
+                write_check_result(error_writer, check_result)?;
 
                 package_names.push(package_name.clone());
             }
