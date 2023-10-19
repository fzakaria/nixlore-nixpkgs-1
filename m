From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/28] tests.nixpkgs-check-by-name: Intermediate SearchPath error
Date: Thu, 19 Oct 2023 01:05:58 +0000
Message-ID: <261939.patch.a755aa7d0251@nixpkgs.nixlore.dev>
In-Reply-To: <261939@nixpkgs.nixlore.dev>
References: <261939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261939/commits/a755aa7d0251e4282ebdfdd33cbb00382b9a004c
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixpkgs-check-by-name/src/check_result.rs | 14 ++++
 .../nixpkgs-check-by-name/src/references.rs   | 64 +++++++++----------
 2 files changed, 46 insertions(+), 32 deletions(-)

diff --git a/pkgs/test/nixpkgs-check-by-name/src/check_result.rs b/pkgs/test/nixpkgs-check-by-name/src/check_result.rs
index 79d3dbe67662..cc004e012931 100644
--- a/pkgs/test/nixpkgs-check-by-name/src/check_result.rs
+++ b/pkgs/test/nixpkgs-check-by-name/src/check_result.rs
@@ -5,6 +5,12 @@ use std::io;
 use std::path::PathBuf;
 
 pub enum CheckError {
+    SearchPath {
+        relative_package_dir: PathBuf,
+        subpath: PathBuf,
+        line: usize,
+        text: String,
+    },
     OutsidePathReference {
         relative_package_dir: PathBuf,
         subpath: PathBuf,
@@ -29,6 +35,14 @@ impl CheckError {
 impl fmt::Display for CheckError {
     fn fmt(&self, f: &mut fmt::Formatter) -> fmt::Result {
         match self {
+            CheckError::SearchPath { relative_package_dir, subpath, line, text } =>
+                write!(
+                    f,
+                    "{}: File {} at line {line} contains the nix search path expression \"{}\" which may point outside the directory of that package.",
+                    relative_package_dir.display(),
+                    subpath.display(),
+                    text
+                ),
             CheckError::OutsidePathReference { relative_package_dir, subpath, line, text } =>
                 write!(
                     f,
diff --git a/pkgs/test/nixpkgs-check-by-name/src/references.rs b/pkgs/test/nixpkgs-check-by-name/src/references.rs
index 30eaee0d7484..dacac9c9ee5c 100644
--- a/pkgs/test/nixpkgs-check-by-name/src/references.rs
+++ b/pkgs/test/nixpkgs-check-by-name/src/references.rs
@@ -144,43 +144,43 @@ fn check_nix_file<W: io::Write>(
         }
 
         // Filters out search paths like <nixpkgs>
-        if text.starts_with('<') {
-            context.error_writer.write(&format!(
-                "{}: File {} at line {line} contains the nix search path expression \"{}\" which may point outside the directory of that package.",
-                context.relative_package_dir.display(),
-                subpath.display(),
-                text
-            ))?;
-            continue;
-        }
-
-        // Resolves the reference of the Nix path
-        // turning `../baz` inside `/foo/bar/default.nix` to `/foo/baz`
-        let check_result = match parent_dir.join(Path::new(&text)).canonicalize() {
-            Ok(target) => {
-                // Then checking if it's still in the package directory
-                // No need to handle the case of it being inside the directory, since we scan through the
-                // entire directory recursively anyways
-                if let Err(_prefix_error) = target.strip_prefix(context.absolute_package_dir) {
-                    CheckError::OutsidePathReference {
-                        relative_package_dir: context.relative_package_dir.clone(),
-                        subpath: subpath.to_path_buf(),
-                        line,
-                        text,
-                    }
-                    .into_result()
-                } else {
-                    pass(())
-                }
-            }
-            Err(e) => CheckError::UnresolvablePathReference {
+        let check_result = if text.starts_with('<') {
+            CheckError::SearchPath {
                 relative_package_dir: context.relative_package_dir.clone(),
                 subpath: subpath.to_path_buf(),
                 line,
                 text,
-                io_error: e,
             }
-            .into_result(),
+            .into_result()
+        } else {
+            // Resolves the reference of the Nix path
+            // turning `../baz` inside `/foo/bar/default.nix` to `/foo/baz`
+            match parent_dir.join(Path::new(&text)).canonicalize() {
+                Ok(target) => {
+                    // Then checking if it's still in the package directory
+                    // No need to handle the case of it being inside the directory, since we scan through the
+                    // entire directory recursively anyways
+                    if let Err(_prefix_error) = target.strip_prefix(context.absolute_package_dir) {
+                        CheckError::OutsidePathReference {
+                            relative_package_dir: context.relative_package_dir.clone(),
+                            subpath: subpath.to_path_buf(),
+                            line,
+                            text,
+                        }
+                        .into_result()
+                    } else {
+                        pass(())
+                    }
+                }
+                Err(e) => CheckError::UnresolvablePathReference {
+                    relative_package_dir: context.relative_package_dir.clone(),
+                    subpath: subpath.to_path_buf(),
+                    line,
+                    text,
+                    io_error: e,
+                }
+                .into_result(),
+            }
         };
 
         write_check_result(context.error_writer, check_result)?;
