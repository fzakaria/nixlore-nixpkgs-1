From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.ruff: fixup tests
Date: Sat, 30 Nov 2024 08:04:44 +0000
Message-ID: <360334.patch.562c3c038598@nixpkgs.nixlore.dev>
In-Reply-To: <360334@nixpkgs.nixlore.dev>
References: <360334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360334/commits/562c3c038598296155c34115b9d45fe1b981075e
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ignores doctest tests in the `red_knot_python_semantic`
subcrate when running compilation in static mode.

For a reason that is unclear to me, it tries to reach out to `cc` as
linker:
```
---- crates/red_knot_python_semantic/src/module_name.rs - module_name::ModuleName::parent (line 84) stdout ----
error: linker `cc` not found
  |
  = note: No such file or directory (os error 2)

error: aborting due to 1 previous error

Couldn't compile the test.
```
---
 pkgs/by-name/ru/ruff/package.nix | 54 ++++++++++++++++++--------------
 1 file changed, 30 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
index ea326706b008..d2c7bb610ae5 100644
--- a/pkgs/by-name/ru/ruff/package.nix
+++ b/pkgs/by-name/ru/ruff/package.nix
@@ -78,30 +78,36 @@ python3Packages.buildPythonPackage rec {
   # Failing on darwin for an unclear reason.
   # According to the maintainers, those tests are from an experimental crate that isn't actually
   # used by ruff currently and can thus be safely skipped.
-  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    "--skip=added_package"
-    "--skip=add_search_path"
-    "--skip=changed_file"
-    "--skip=changed_versions_file"
-    "--skip=deleted_file"
-    "--skip=directory_deleted"
-    "--skip=directory_moved_to_trash"
-    "--skip=directory_moved_to_workspace"
-    "--skip=directory_renamed"
-    "--skip=hard_links_in_workspace"
-    "--skip=hard_links_to_target_outside_workspace"
-    "--skip=move_file_to_trash"
-    "--skip=move_file_to_workspace"
-    "--skip=nested_packages_delete_root"
-    "--skip=new_file"
-    "--skip=new_ignored_file"
-    "--skip=removed_package"
-    "--skip=rename_file"
-    "--skip=search_path"
-    "--skip=unix::changed_metadata"
-    "--skip=unix::symlinked_module_search_path"
-    "--skip=unix::symlink_inside_workspace"
-  ];
+  checkFlags =
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      "--skip=added_package"
+      "--skip=add_search_path"
+      "--skip=changed_file"
+      "--skip=changed_versions_file"
+      "--skip=deleted_file"
+      "--skip=directory_deleted"
+      "--skip=directory_moved_to_trash"
+      "--skip=directory_moved_to_workspace"
+      "--skip=directory_renamed"
+      "--skip=hard_links_in_workspace"
+      "--skip=hard_links_to_target_outside_workspace"
+      "--skip=move_file_to_trash"
+      "--skip=move_file_to_workspace"
+      "--skip=nested_packages_delete_root"
+      "--skip=new_file"
+      "--skip=new_ignored_file"
+      "--skip=removed_package"
+      "--skip=rename_file"
+      "--skip=search_path"
+      "--skip=unix::changed_metadata"
+      "--skip=unix::symlinked_module_search_path"
+      "--skip=unix::symlink_inside_workspace"
+    ]
+    # Ignore a couple doctests that trigger a "error: linker `cc` not found" error.
+    ++ lib.optionals stdenv.hostPlatform.isStatic [
+      "--skip=module_name::ModuleName"
+      "--skip=cache_key::CacheKey"
+    ];
 
   nativeCheckInputs = [
     versionCheckHook
