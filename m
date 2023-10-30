From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] tests.nixpkgs-check-by-name: Intermediate InvalidPackageName error
Date: Mon, 30 Oct 2023 19:17:15 +0000
Message-ID: <264423.patch.e7d9cc96ed0f@nixpkgs.nixlore.dev>
In-Reply-To: <264423@nixpkgs.nixlore.dev>
References: <264423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264423/commits/e7d9cc96ed0f8edeb52a2dbeefdcf00e4aedf8ee
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixpkgs-check-by-name/src/check_result.rs | 10 ++++++++
 .../nixpkgs-check-by-name/src/structure.rs    | 25 +++++++++++++------
 2 files changed, 27 insertions(+), 8 deletions(-)

diff --git a/pkgs/test/nixpkgs-check-by-name/src/check_result.rs b/pkgs/test/nixpkgs-check-by-name/src/check_result.rs
index e42652039c2c..ff90ea7c5092 100644
--- a/pkgs/test/nixpkgs-check-by-name/src/check_result.rs
+++ b/pkgs/test/nixpkgs-check-by-name/src/check_result.rs
@@ -7,6 +7,10 @@ use std::io;
 use std::path::PathBuf;
 
 pub enum CheckError {
+    InvalidPackageName {
+        relative_package_dir: PathBuf,
+        package_name: String,
+    },
     IncorrectShard {
         relative_package_dir: PathBuf,
         correct_relative_package_dir: PathBuf,
@@ -79,6 +83,12 @@ impl CheckError {
 impl fmt::Display for CheckError {
     fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
         match self {
+            CheckError::InvalidPackageName { relative_package_dir, package_name } =>
+                write!(
+                    f,
+                    "{}: Invalid package directory name \"{package_name}\", must be ASCII characters consisting of a-z, A-Z, 0-9, \"-\" or \"_\".",
+                    relative_package_dir.display(),
+                ),
             CheckError::IncorrectShard { relative_package_dir, correct_relative_package_dir } =>
                 write!(
                     f,
diff --git a/pkgs/test/nixpkgs-check-by-name/src/structure.rs b/pkgs/test/nixpkgs-check-by-name/src/structure.rs
index 8dc9ca61940a..e2d03d83a53f 100644
--- a/pkgs/test/nixpkgs-check-by-name/src/structure.rs
+++ b/pkgs/test/nixpkgs-check-by-name/src/structure.rs
@@ -105,12 +105,15 @@ impl Nixpkgs {
                 }
 
                 let package_name_valid = PACKAGE_NAME_REGEX.is_match(&package_name);
-                if !package_name_valid {
-                    error_writer.write(&format!(
-                        "{}: Invalid package directory name \"{package_name}\", must be ASCII characters consisting of a-z, A-Z, 0-9, \"-\" or \"_\".",
-                        relative_package_dir.display(),
-                    ))?;
-                }
+                let name_check_result = if !package_name_valid {
+                    CheckError::InvalidPackageName {
+                        relative_package_dir: relative_package_dir.clone(),
+                        package_name: package_name.clone(),
+                    }
+                    .into_result()
+                } else {
+                    pass(())
+                };
 
                 let correct_relative_package_dir = Nixpkgs::relative_dir_for_package(&package_name);
                 let shard_check_result = if relative_package_dir != correct_relative_package_dir {
@@ -144,8 +147,14 @@ impl Nixpkgs {
                     pass(())
                 };
 
-                let check_result =
-                    flatten_check_results([shard_check_result, package_nix_check_result], |_| ());
+                let check_result = flatten_check_results(
+                    [
+                        name_check_result,
+                        shard_check_result,
+                        package_nix_check_result,
+                    ],
+                    |_| (),
+                );
 
                 write_check_result(error_writer, check_result)?;
 
