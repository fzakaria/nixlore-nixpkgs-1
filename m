From: "Alice Carroll" <git@alice-carroll.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] importCargoLock: Fix vendoring members when a manifest only inherits lints from the workspace
Date: Fri, 16 Aug 2024 07:46:33 +0000
Message-ID: <335051.patch.fb6f374d56fc@nixpkgs.nixlore.dev>
In-Reply-To: <335051@nixpkgs.nixlore.dev>
References: <335051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335051/commits/fb6f374d56fc599f958a0c418511fddd7f46257e
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In #274631 we introduced workspace lint inheritance in vendored
dependencies, but the python script would not actually update the crate
manifest if there are no other changes
---
 .../rust/replace-workspace-values.py          | 102 +++++++++---------
 .../rust/test/import-cargo-lock/default.nix   |  13 ++-
 .../crate.toml                                |   3 +
 .../want.toml                                 |   6 ++
 .../workspace.toml                            |   6 ++
 .../workspace-lints-300532/crate.toml         |  16 +++
 .../workspace-lints-300532/default.nix        |   7 ++
 .../workspace-lints-300532/want.toml          |  25 +++++
 .../workspace-lints-300532/workspace.toml     |   5 +
 9 files changed, 130 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/build-support/rust/test/import-cargo-lock/workspace-lints-300532/crate.toml
 create mode 100644 pkgs/build-support/rust/test/import-cargo-lock/workspace-lints-300532/default.nix
 create mode 100644 pkgs/build-support/rust/test/import-cargo-lock/workspace-lints-300532/want.toml
 create mode 100644 pkgs/build-support/rust/test/import-cargo-lock/workspace-lints-300532/workspace.toml

diff --git a/pkgs/build-support/rust/replace-workspace-values.py b/pkgs/build-support/rust/replace-workspace-values.py
index 003023ff2560..545594b20eaf 100644
--- a/pkgs/build-support/rust/replace-workspace-values.py
+++ b/pkgs/build-support/rust/replace-workspace-values.py
@@ -4,7 +4,7 @@
 # Please run `mypy --strict`, `black`, and `isort --profile black` on this after editing, thanks!
 
 import sys
-from typing import Any
+from typing import Any, Literal, assert_type
 
 import tomli
 import tomli_w
@@ -19,50 +19,58 @@ def load_file(path: str) -> dict[str, Any]:
 # See `inner_dependency_inherit_with`:
 # https://github.com/rust-lang/cargo/blob/4de0094ac78743d2c8ff682489e35c8a7cafe8e4/src/cargo/util/toml/mod.rs#L982
 def replace_key(
-    workspace_manifest: dict[str, Any], table: dict[str, Any], section: str, key: str
+    workspace_manifest: dict[str, Any],
+    table: dict[str, Any],
+    section: Literal["package", "dependencies"],
+    key: str,
 ) -> bool:
-    if (
-        isinstance(table[key], dict)
-        and "workspace" in table[key]
-        and table[key]["workspace"] is True
-    ):
-        print("replacing " + key)
+    if not isinstance(table[key], dict) or table[key].get("workspace") is not True:
+        return False
+    print("replacing " + key)
 
-        local_dep = table[key]
-        del local_dep["workspace"]
+    local_dep = table[key]
+    del local_dep["workspace"]
 
-        workspace_dep = workspace_manifest[section][key]
+    workspace_dep: str | dict[str, Any] = workspace_manifest[section][key]
 
-        if section == "dependencies":
-            if isinstance(workspace_dep, str):
-                workspace_dep = {"version": workspace_dep}
+    if section == "package":
+        table[key] = workspace_dep
+        return True
 
-            final: dict[str, Any] = workspace_dep.copy()
+    _ = assert_type(section, Literal["dependencies"])
 
-            merged_features = local_dep.pop("features", []) + workspace_dep.get("features", [])
-            if merged_features:
-                final["features"] = merged_features
+    if isinstance(workspace_dep, str):
+        workspace_dep = {"version": workspace_dep}
 
-            local_default_features = local_dep.pop("default-features", None)
-            workspace_default_features = workspace_dep.get("default-features")
+    final: dict[str, Any] = workspace_dep.copy()
 
-            if not workspace_default_features and local_default_features:
-                final["default-features"] = True
+    merged_features = local_dep.pop("features", []) + workspace_dep.get("features", [])
+    if merged_features:
+        final["features"] = merged_features
 
-            optional = local_dep.pop("optional", False)
-            if optional:
-                final["optional"] = True
+    local_default_features = local_dep.pop("default-features", None)
+    workspace_default_features = workspace_dep.get("default-features")
 
-            if local_dep:
-                raise Exception(f"Unhandled keys in inherited dependency {key}: {local_dep}")
+    if not workspace_default_features and local_default_features:
+        final["default-features"] = True
 
-            table[key] = final
-        elif section == "package":
-            table[key] = workspace_dep
+    optional = local_dep.pop("optional", False)
+    if optional:
+        final["optional"] = True
 
-        return True
+    if local_dep:
+        raise Exception(f"Unhandled keys in inherited dependency {key}: {local_dep}")
+
+    table[key] = final
+
+    # crate_features = local_dep.get("features", [])
+
+    # local_dep.update(workspace_copy)
+    # merged_features = crate_features + workspace_copy.get("features", [])
+    # if len(merged_features) > len(crate_features):
+    #     local_dep["features"] = list(dict.fromkeys(merged_features))
 
-    return False
+    return True
 
 
 def replace_dependencies(
@@ -71,9 +79,9 @@ def replace_dependencies(
     changed = False
 
     for key in ["dependencies", "dev-dependencies", "build-dependencies"]:
-        if key in root:
-            for k in root[key].keys():
-                changed |= replace_key(workspace_manifest, root[key], "dependencies", k)
+        deps = root.get(key, {})
+        for k in deps:
+            changed |= replace_key(workspace_manifest, deps, "dependencies", k)
 
     return changed
 
@@ -84,13 +92,15 @@ def main() -> None:
     if "workspace" not in top_cargo_toml:
         # If top_cargo_toml is not a workspace manifest, then this script was probably
         # ran on something that does not actually use workspace dependencies
-        print(f"{sys.argv[2]} is not a workspace manifest, doing nothing.")
-        return
+        raise Exception(f"{sys.argv[2]} is not a workspace manifest.")
 
     crate_manifest = load_file(sys.argv[1])
     workspace_manifest = top_cargo_toml["workspace"]
 
     if "workspace" in crate_manifest:
+        print(
+            f"{sys.argv[1]} is a workspace manifest, skipping", file=sys.stderr
+        )
         return
 
     changed = False
@@ -102,21 +112,15 @@ def main() -> None:
 
     changed |= replace_dependencies(workspace_manifest, crate_manifest)
 
-    if "target" in crate_manifest:
-        for key in crate_manifest["target"].keys():
-            changed |= replace_dependencies(
-                workspace_manifest, crate_manifest["target"][key]
-            )
-
-    if (
-        "lints" in crate_manifest
-        and "workspace" in crate_manifest["lints"]
-        and crate_manifest["lints"]["workspace"] is True
-    ):
+    for value in crate_manifest.get("target", {}).values():
+        changed |= replace_dependencies(workspace_manifest, value)
+
+    if crate_manifest.get("lints", {}).get("workspace") is True:
+        changed = True
         crate_manifest["lints"] = workspace_manifest["lints"]
 
     if not changed:
-        return
+        return print(f"{sys.argv[1]} is unchanged, skipping", file=sys.stderr)
 
     with open(sys.argv[1], "wb") as f:
         tomli_w.dump(crate_manifest, f)
diff --git a/pkgs/build-support/rust/test/import-cargo-lock/default.nix b/pkgs/build-support/rust/test/import-cargo-lock/default.nix
index 26e6487989c4..775358fa5b68 100644
--- a/pkgs/build-support/rust/test/import-cargo-lock/default.nix
+++ b/pkgs/build-support/rust/test/import-cargo-lock/default.nix
@@ -2,7 +2,11 @@
 
 # Build like this from nixpkgs root:
 # $ nix-build -A tests.importCargoLock
-{
+let
+  replaceWorkspaceValues = writers.writePython3 "replace-workspace-values"
+    { libraries = with python3Packages; [ tomli tomli-w ]; flakeIgnore = [ "E501" "W503" ]; }
+    (builtins.readFile ../../replace-workspace-values.py);
+in {
   basic = callPackage ./basic { };
   basicDynamic = callPackage ./basic-dynamic { };
   gitDependency = callPackage ./git-dependency { };
@@ -13,8 +17,9 @@
   maturin = maturin.tests.pyo3;
   v1 = callPackage ./v1 { };
   gitDependencyWorkspaceInheritance = callPackage ./git-dependency-workspace-inheritance {
-    replaceWorkspaceValues = writers.writePython3 "replace-workspace-values"
-      { libraries = with python3Packages; [ tomli tomli-w ]; flakeIgnore = [ "E501" "W503" ]; }
-      (builtins.readFile ../../replace-workspace-values.py);
+    inherit replaceWorkspaceValues;
+  };
+  workspaceLints = callPackage ./workspace-lints-300532 {
+    inherit replaceWorkspaceValues;
   };
 }
diff --git a/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/crate.toml b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/crate.toml
index f7b62aed3514..6a89b1124f0a 100644
--- a/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/crate.toml
+++ b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/crate.toml
@@ -11,3 +11,6 @@ keywords = [
 [dependencies]
 foo = { workspace = true, features = ["cat"] }
 bar = "1.0.0"
+
+[lints]
+workspace = true
diff --git a/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/want.toml b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/want.toml
index ec1331455bec..acfcaf92aa7e 100644
--- a/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/want.toml
+++ b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/want.toml
@@ -17,3 +17,9 @@ features = [
     "meow",
 ]
 version = "1.0.0"
+
+[lints.rust]
+unsafe_code = "forbid"
+
+[lints.clippy]
+pedantic = "warn"
diff --git a/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/workspace.toml b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/workspace.toml
index c58112a782d0..8dd649418557 100644
--- a/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/workspace.toml
+++ b/pkgs/build-support/rust/test/import-cargo-lock/git-dependency-workspace-inheritance/workspace.toml
@@ -3,3 +3,9 @@ version = "1.0.0"
 
 [workspace.dependencies]
 foo = { version = "1.0.0", features = ["meow"] }
+
+[workspace.lints.rust]
+unsafe_code = "forbid"
+
+[workspace.lints.clippy]
+pedantic = "warn"
diff --git a/pkgs/build-support/rust/test/import-cargo-lock/workspace-lints-300532/crate.toml b/pkgs/build-support/rust/test/import-cargo-lock/workspace-lints-300532/crate.toml
new file mode 100644
index 000000000000..20d9a1a9fc99
--- /dev/null
+++ b/pkgs/build-support/rust/test/import-cargo-lock/workspace-lints-300532/crate.toml
@@ -0,0 +1,16 @@
+[package]
+name = "im_using_workspace_lints"
+version = "1.0.0"
+publish = false
+keywords = [
+    "workspace",
+    "other_thing",
+    "third_thing",
+]
+
+[dependencies]
+foo = { version = "1.0.0", features = ["cat", "meow"] }
+bar = "1.0.0"
+
+[lints]
+workspace = true
diff --git a/pkgs/build-support/rust/test/import-cargo-lock/workspace-lints-300532/default.nix b/pkgs/build-support/rust/test/import-cargo-lock/workspace-lints-300532/default.nix
new file mode 100644
index 000000000000..dd754cd3589b
--- /dev/null
+++ b/pkgs/build-support/rust/test/import-cargo-lock/workspace-lints-300532/default.nix
@@ -0,0 +1,7 @@
+{ replaceWorkspaceValues, runCommand }:
+
+runCommand "workspace-lints-300532" { } ''
+  cp --no-preserve=mode ${./crate.toml} "$out"
+  ${replaceWorkspaceValues} "$out" ${./workspace.toml}
+  diff -u "$out" ${./want.toml}
+''
diff --git a/pkgs/build-support/rust/test/import-cargo-lock/workspace-lints-300532/want.toml b/pkgs/build-support/rust/test/import-cargo-lock/workspace-lints-300532/want.toml
new file mode 100644
index 000000000000..32ab29a0dfed
--- /dev/null
+++ b/pkgs/build-support/rust/test/import-cargo-lock/workspace-lints-300532/want.toml
@@ -0,0 +1,25 @@
+[package]
+name = "im_using_workspace_lints"
+version = "1.0.0"
+publish = false
+keywords = [
+    "workspace",
+    "other_thing",
+    "third_thing",
+]
+
+[dependencies]
+bar = "1.0.0"
+
+[dependencies.foo]
+version = "1.0.0"
+features = [
+    "cat",
+    "meow",
+]
+
+[lints.rust]
+unsafe_code = "forbid"
+
+[lints.clippy]
+pedantic = "warn"
diff --git a/pkgs/build-support/rust/test/import-cargo-lock/workspace-lints-300532/workspace.toml b/pkgs/build-support/rust/test/import-cargo-lock/workspace-lints-300532/workspace.toml
new file mode 100644
index 000000000000..70f3118441f8
--- /dev/null
+++ b/pkgs/build-support/rust/test/import-cargo-lock/workspace-lints-300532/workspace.toml
@@ -0,0 +1,5 @@
+[workspace.lints.rust]
+unsafe_code = "forbid"
+
+[workspace.lints.clippy]
+pedantic = "warn"
