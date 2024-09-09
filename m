From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pythonRelaxDepsHook: add pythonRelaxDepsUpperOnly
Date: Mon, 09 Sep 2024 02:02:43 +0000
Message-ID: <340649.patch.9fc61f6e2fed@nixpkgs.nixlore.dev>
In-Reply-To: <340649@nixpkgs.nixlore.dev>
References: <340649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340649/commits/9fc61f6e2fed5952d3f50b6454312ffefaa954f3
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md    | 11 +++++--
 .../manual/release-notes/rl-2411.section.md   |  2 ++
 .../python/hooks/python-relax-deps-hook.py    | 29 ++++++++++++++++++-
 .../python/hooks/python-relax-deps-hook.sh    |  8 +++++
 4 files changed, 47 insertions(+), 3 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index d94acf130a2c..6d1ec13e887c 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -1347,8 +1347,15 @@ pkg1
 pkg3
 ```
 
-Another option is to pass `true`, that will relax/remove all dependencies, for
-example:
+If you also add `pythonRelaxDepsUpperOnly = true;` you will retain the lower version bound:
+
+```
+pkg1
+pkg3>=1.0
+```
+
+Instead of a list of dependencies you may pass `true`, which will relax/remove
+all dependencies, for example:
 
 ```nix
 {
diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index a3042b88bf5f..9a3684df6fce 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -442,6 +442,8 @@
   `goModules`, `modRoot`, `vendorHash`, `deleteVendor`, and `proxyVendor` are now passed as derivation attributes.
   `goModules` and `vendorHash` are no longer placed under `passthru`.
 
+- `python3Packages.pythonRelaxDepsHook` now supports the option `pythonRelaxDepsUpperOnly`, which will retain the lower version constraints if set to `true`.
+
 - `hareHook` has been added as the language framework for Hare. From now on, it,
   not the `hare` package, should be added to `nativeBuildInputs` when building
   Hare programs.
diff --git a/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.py b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.py
index 20f5b5a27d7f..1d1b98b1994c 100644
--- a/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.py
+++ b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.py
@@ -10,6 +10,7 @@ import sys
 from argparse import ArgumentParser
 
 from packaging.metadata import Metadata, parse_email
+from packaging.specifiers import Specifier, SpecifierSet
 
 argparser = ArgumentParser()
 argparser.add_argument(
@@ -42,6 +43,9 @@ argparser.add_argument(
     default=[],
     help="Which dependency to remove, can be provided multiple times",
 )
+argparser.add_argument(
+    "--relax-upper-only", action="store_true", help="Relax upper version constraints"
+)
 
 
 if __name__ == "__main__":
@@ -63,7 +67,30 @@ if __name__ == "__main__":
 
         # relax
         if args.relax_all or requirement.name in args.relax:
-            requirement.specifier = None
+
+            # relax all version constraints
+            if not args.relax_upper_only:
+                requirement.specifier = None
+
+            # relax upper version constraints, if any
+            elif requirement.specifier:
+                new_specifier_set = []
+                for specifier in requirement.specifier:
+                    if specifier.operator in (">", ">="):
+                        # keep
+                        new_specifier_set.append(specifier)
+                    elif specifier.operator in ("~=", "=="):
+                        # relax
+                        new_specifier_set.append(Specifier(f">={specifier.version}"))
+                    elif specifier.operator in ("!=", "<=", "<", "==="):
+                        # remove
+                        pass
+                    else:
+                        # packaging.specifiers.Specifier should raise packaging.specifiers.InvalidSpecifier in this case
+                        assert False, f"unknown specifier operator: {specifier.operator!r}"
+                requirement.specifier = SpecifierSet(
+                    ",".join(sorted(str(s) for s in new_specifier_set))
+                )
 
         new_requires_dist.append(requirement)
 
diff --git a/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
index 2027a23c2665..6bc9cc3a5570 100644
--- a/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
@@ -11,6 +11,10 @@
 #     # This will relax the dependency restrictions
 #     # e.g.: abc>1,<=2 -> abc
 #     pythonRelaxDeps = [ "abc" ];
+#     # This will relax only the upper bound
+#     # e.g.: abc>1,<=2 -> abc>1
+#     pythonRelaxDeps = [ "abc" ];
+#     pythonRelaxDepsUpperOnly = true;
 #     # This will relax all dependencies restrictions instead
 #     # pythonRelaxDeps = true;
 #     # This will remove the dependency
@@ -65,6 +69,10 @@ pythonRelaxDepsHook() {
         done
     fi
 
+    if [[ "${pythonRelaxDepsUpperOnly:-0}" == 1 ]]; then
+        hookArgs+=(--relax-upper-only)
+    fi
+
     # We generally shouldn't have multiple wheel files, but let's be safer here
     for wheel in *".whl"; do
 
