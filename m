From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] tests.nixpkgs-check-by-name: Remove PackageContext helper
Date: Mon, 30 Oct 2023 19:17:33 +0000
Message-ID: <264423.patch.7753969628f2@nixpkgs.nixlore.dev>
In-Reply-To: <264423@nixpkgs.nixlore.dev>
References: <264423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264423/commits/7753969628f2d229d2e9fc40a904d5f08dece09b
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was not really necessary anymore
---
 .../nixpkgs-check-by-name/src/references.rs   | 62 ++++++++-----------
 1 file changed, 27 insertions(+), 35 deletions(-)

diff --git a/pkgs/test/nixpkgs-check-by-name/src/references.rs b/pkgs/test/nixpkgs-check-by-name/src/references.rs
index c437ebd222f8..0561a9b22e85 100644
--- a/pkgs/test/nixpkgs-check-by-name/src/references.rs
+++ b/pkgs/test/nixpkgs-check-by-name/src/references.rs
@@ -7,15 +7,7 @@ use anyhow::Context;
 use rnix::{Root, SyntaxKind::NODE_PATH};
 use std::ffi::OsStr;
 use std::fs::read_to_string;
-use std::path::{Path, PathBuf};
-
-/// Small helper so we don't need to pass in the same arguments to all functions
-struct PackageContext<'a> {
-    /// The package directory relative to Nixpkgs, such as `pkgs/by-name/fo/foo`
-    relative_package_dir: &'a PathBuf,
-    /// The absolute package directory
-    absolute_package_dir: &'a PathBuf,
-}
+use std::path::Path;
 
 /// Check that every package directory in pkgs/by-name doesn't link to outside that directory.
 /// Both symlinks and Nix path expressions are checked.
@@ -23,22 +15,21 @@ pub fn check_references(
     relative_package_dir: &Path,
     absolute_package_dir: &Path,
 ) -> validation::Result<()> {
-    let context = PackageContext {
-        relative_package_dir: &relative_package_dir.to_path_buf(),
-        absolute_package_dir: &absolute_package_dir.to_path_buf(),
-    };
-
     // The empty argument here is the subpath under the package directory to check
     // An empty one means the package directory itself
-    check_path(&context, Path::new("")).context(format!(
+    check_path(relative_package_dir, absolute_package_dir, Path::new("")).context(format!(
         "While checking the references in package directory {}",
         relative_package_dir.display()
     ))
 }
 
 /// Checks for a specific path to not have references outside
-fn check_path(context: &PackageContext, subpath: &Path) -> validation::Result<()> {
-    let path = context.absolute_package_dir.join(subpath);
+fn check_path(
+    relative_package_dir: &Path,
+    absolute_package_dir: &Path,
+    subpath: &Path,
+) -> validation::Result<()> {
+    let path = absolute_package_dir.join(subpath);
 
     Ok(if path.is_symlink() {
         // Check whether the symlink resolves to outside the package directory
@@ -46,9 +37,9 @@ fn check_path(context: &PackageContext, subpath: &Path) -> validation::Result<()
             Ok(target) => {
                 // No need to handle the case of it being inside the directory, since we scan through the
                 // entire directory recursively anyways
-                if let Err(_prefix_error) = target.strip_prefix(context.absolute_package_dir) {
+                if let Err(_prefix_error) = target.strip_prefix(absolute_package_dir) {
                     NixpkgsProblem::OutsideSymlink {
-                        relative_package_dir: context.relative_package_dir.clone(),
+                        relative_package_dir: relative_package_dir.to_path_buf(),
                         subpath: subpath.to_path_buf(),
                     }
                     .into()
@@ -57,7 +48,7 @@ fn check_path(context: &PackageContext, subpath: &Path) -> validation::Result<()
                 }
             }
             Err(io_error) => NixpkgsProblem::UnresolvableSymlink {
-                relative_package_dir: context.relative_package_dir.clone(),
+                relative_package_dir: relative_package_dir.to_path_buf(),
                 subpath: subpath.to_path_buf(),
                 io_error,
             }
@@ -70,7 +61,7 @@ fn check_path(context: &PackageContext, subpath: &Path) -> validation::Result<()
                 .into_iter()
                 .map(|entry| {
                     let entry_subpath = subpath.join(entry.file_name());
-                    check_path(context, &entry_subpath)
+                    check_path(relative_package_dir, absolute_package_dir, &entry_subpath)
                         .context(format!("Error while recursing into {}", subpath.display()))
                 })
                 .collect_vec()?,
@@ -79,10 +70,9 @@ fn check_path(context: &PackageContext, subpath: &Path) -> validation::Result<()
         // Only check Nix files
         if let Some(ext) = path.extension() {
             if ext == OsStr::new("nix") {
-                check_nix_file(context, subpath).context(format!(
-                    "Error while checking Nix file {}",
-                    subpath.display()
-                ))?
+                check_nix_file(relative_package_dir, absolute_package_dir, subpath).context(
+                    format!("Error while checking Nix file {}", subpath.display()),
+                )?
             } else {
                 Success(())
             }
@@ -97,8 +87,12 @@ fn check_path(context: &PackageContext, subpath: &Path) -> validation::Result<()
 
 /// Check whether a nix file contains path expression references pointing outside the package
 /// directory
-fn check_nix_file(context: &PackageContext, subpath: &Path) -> validation::Result<()> {
-    let path = context.absolute_package_dir.join(subpath);
+fn check_nix_file(
+    relative_package_dir: &Path,
+    absolute_package_dir: &Path,
+    subpath: &Path,
+) -> validation::Result<()> {
+    let path = absolute_package_dir.join(subpath);
     let parent_dir = path.parent().context(format!(
         "Could not get parent of path {}",
         subpath.display()
@@ -110,7 +104,7 @@ fn check_nix_file(context: &PackageContext, subpath: &Path) -> validation::Resul
     let root = Root::parse(&contents);
     if let Some(error) = root.errors().first() {
         return Ok(NixpkgsProblem::CouldNotParseNix {
-            relative_package_dir: context.relative_package_dir.clone(),
+            relative_package_dir: relative_package_dir.to_path_buf(),
             subpath: subpath.to_path_buf(),
             error: error.clone(),
         }
@@ -131,7 +125,7 @@ fn check_nix_file(context: &PackageContext, subpath: &Path) -> validation::Resul
                 // Filters out ./foo/${bar}/baz
                 // TODO: We can just check ./foo
                 NixpkgsProblem::PathInterpolation {
-                    relative_package_dir: context.relative_package_dir.clone(),
+                    relative_package_dir: relative_package_dir.to_path_buf(),
                     subpath: subpath.to_path_buf(),
                     line,
                     text,
@@ -140,7 +134,7 @@ fn check_nix_file(context: &PackageContext, subpath: &Path) -> validation::Resul
             } else if text.starts_with('<') {
                 // Filters out search paths like <nixpkgs>
                 NixpkgsProblem::SearchPath {
-                    relative_package_dir: context.relative_package_dir.clone(),
+                    relative_package_dir: relative_package_dir.to_path_buf(),
                     subpath: subpath.to_path_buf(),
                     line,
                     text,
@@ -154,11 +148,9 @@ fn check_nix_file(context: &PackageContext, subpath: &Path) -> validation::Resul
                         // Then checking if it's still in the package directory
                         // No need to handle the case of it being inside the directory, since we scan through the
                         // entire directory recursively anyways
-                        if let Err(_prefix_error) =
-                            target.strip_prefix(context.absolute_package_dir)
-                        {
+                        if let Err(_prefix_error) = target.strip_prefix(absolute_package_dir) {
                             NixpkgsProblem::OutsidePathReference {
-                                relative_package_dir: context.relative_package_dir.clone(),
+                                relative_package_dir: relative_package_dir.to_path_buf(),
                                 subpath: subpath.to_path_buf(),
                                 line,
                                 text,
@@ -169,7 +161,7 @@ fn check_nix_file(context: &PackageContext, subpath: &Path) -> validation::Resul
                         }
                     }
                     Err(e) => NixpkgsProblem::UnresolvablePathReference {
-                        relative_package_dir: context.relative_package_dir.clone(),
+                        relative_package_dir: relative_package_dir.to_path_buf(),
                         subpath: subpath.to_path_buf(),
                         line,
                         text,
