From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pythonRelaxDepsHook: reimplement in python
Date: Mon, 09 Sep 2024 02:02:42 +0000
Message-ID: <340649.patch.a4ee73f744af@nixpkgs.nixlore.dev>
In-Reply-To: <340649@nixpkgs.nixlore.dev>
References: <340649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340649/commits/a4ee73f744af3de84a43764b2c8f0b69d0e2d078
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/default.nix     |  1 +
 .../python/hooks/python-relax-deps-hook.py    | 88 +++++++++++++++++++
 .../python/hooks/python-relax-deps-hook.sh    | 45 ++++------
 3 files changed, 104 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/hooks/python-relax-deps-hook.py

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index ca70d452c808..f6e3c7e09cda 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -163,6 +163,7 @@ in {
       name = "python-relax-deps-hook";
       substitutions = {
         inherit pythonInterpreter pythonSitePackages wheel;
+        hook = ./python-relax-deps-hook.py;
       };
     } ./python-relax-deps-hook.sh) {};
 
diff --git a/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.py b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.py
new file mode 100644
index 000000000000..20f5b5a27d7f
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.py
@@ -0,0 +1,88 @@
+#!/usr/bin/env python3
+"""
+relax or remove dependencies specified in a wheel METADATA file.
+"""
+
+import email.message
+import email.parser
+import email.policy
+import sys
+from argparse import ArgumentParser
+
+from packaging.metadata import Metadata, parse_email
+
+argparser = ArgumentParser()
+argparser.add_argument(
+    "metadata", help="Path to the wheel METADATA file to relax"
+)
+argparser.add_argument(
+    "-o", "--output", default=None, help="Where to write the relaxed METADATA file"
+)
+argparser.add_argument(
+    "-i", "--in-place", action="store_true", help="Modify the relaxed METADATA in place"
+)
+argparser.add_argument(
+    "--print", action="store_true", help="Print the relaxed METADATA file"
+)
+argparser.add_argument(
+    "--relax-all", action="store_true", help="Relax all version constraints"
+)
+argparser.add_argument(
+    "--remove-all", action="store_true", help="Remove all dependencies"
+)
+argparser.add_argument(
+    "--relax",
+    action="append",
+    default=[],
+    help="Which dependency to relax, can be provided multiple times",
+)
+argparser.add_argument(
+    "--remove",
+    action="append",
+    default=[],
+    help="Which dependency to remove, can be provided multiple times",
+)
+
+
+if __name__ == "__main__":
+    args = argparser.parse_args()
+
+    # open and parse wheel METADATA file:
+    with open(args.metadata, "rb") as fd:
+        metadata_bytes = fd.read()
+
+    metadata_raw_fields, _ = parse_email(metadata_bytes)
+    metadata = Metadata.from_raw(metadata_raw_fields)
+
+    # iterate through the "Requires-Dist" entries and either remove or relax them
+    new_requires_dist = []
+    for requirement in metadata.requires_dist:
+        # remove
+        if args.remove_all or requirement.name in args.remove:
+            continue
+
+        # relax
+        if args.relax_all or requirement.name in args.relax:
+            requirement.specifier = None
+
+        new_requires_dist.append(requirement)
+
+    metadata.requires_dist = new_requires_dist
+
+    # parse and generate bytes to avoid mangling fields
+    metadata_parser = email.parser.BytesParser(policy=email.policy.compat32.clone(max_line_length=None))
+    metadata_parsed: email.message.Message = metadata_parser.parsebytes(metadata_bytes)
+
+    # drop all "Requires-Dist" headers and append the modified ones
+    del metadata_parsed["Requires-Dist"]
+    for requirement in metadata.requires_dist:
+        metadata_parsed.set_raw("Requires-Dist", str(requirement))
+
+    if args.print:
+        # print(metadata_parsed.as_bytes().decode())
+        sys.stdout.buffer.write(metadata_parsed.as_bytes())
+        sys.stdout.buffer.sync()
+
+    if args.output or args.in_place:
+        with open(args.metadata if args.in_place else args.output, "wb") as fd:
+            fd.write(metadata_parsed.as_bytes())
diff --git a/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
index 7fd1b52a04bf..2027a23c2665 100644
--- a/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/python-relax-deps-hook.sh
@@ -24,7 +24,7 @@
 # IMPLEMENTATION NOTES:
 #
 # The "Requires-Dist" dependency specification format is described in PEP 508.
-# Examples that the regular expressions in this hook needs to support:
+# Examples that this hook needs to support:
 #
 # Requires-Dist: foo
 #   -> foo
@@ -36,48 +36,35 @@
 #   -> foo[optional, xyz]
 # Requires-Dist: foo[optional]~=1.2.3 ; os_name = "posix"
 #   -> foo[optional] ; os_name = "posix"
-#
-# Currently unsupported: URL specs (foo @ https://example.com/a.zip).
 
-_pythonRelaxDeps() {
-    local -r metadata_file="$1"
+
+pythonRelaxDepsHook() {
+    pushd dist
+
+    local -r unpack_dir="unpacked"
+    local -r metadata_file="$unpack_dir/*/*.dist-info/METADATA"
+    local -a hookArgs=()
 
     if [[ -z "${pythonRelaxDeps:-}" ]] || [[ "$pythonRelaxDeps" == 0 ]]; then
-        return
+        :
     elif [[ "$pythonRelaxDeps" == 1 ]]; then
-        sed -i "$metadata_file" -r \
-            -e 's/(Requires-Dist: [a-zA-Z0-9_.-]+\s*(\[[^]]+\])?)[^;]*(;.*)?/\1\3/'
+        hookArgs+=(--relax-all)
     else
         for dep in $pythonRelaxDeps; do
-            sed -i "$metadata_file" -r \
-                -e "s/(Requires-Dist: $dep\s*(\[[^]]+\])?)[^;]*(;.*)?/\1\3/i"
+            hookArgs+=(--relax "$dep")
         done
     fi
-}
-
-_pythonRemoveDeps() {
-    local -r metadata_file="$1"
 
     if [[ -z "${pythonRemoveDeps:-}" ]] || [[ "$pythonRemoveDeps" == 0 ]]; then
-        return
+        :
     elif [[ "$pythonRemoveDeps" == 1 ]]; then
-        sed -i "$metadata_file" \
-            -e '/Requires-Dist:.*/d'
+        hookArgs+=(--remove-all)
     else
         for dep in $pythonRemoveDeps; do
-            sed -i "$metadata_file" \
-                -e "/Requires-Dist: $dep/d"
+            hookArgs+=(--remove "$dep")
         done
     fi
 
-}
-
-pythonRelaxDepsHook() {
-    pushd dist
-
-    local -r unpack_dir="unpacked"
-    local -r metadata_file="$unpack_dir/*/*.dist-info/METADATA"
-
     # We generally shouldn't have multiple wheel files, but let's be safer here
     for wheel in *".whl"; do
 
@@ -85,9 +72,7 @@ pythonRelaxDepsHook() {
             @pythonInterpreter@ -m wheel unpack --dest "$unpack_dir" "$wheel"
         rm -rf "$wheel"
 
-        # Using no quotes on purpose since we need to expand the glob from `$metadata_file`
-        _pythonRelaxDeps $metadata_file
-        _pythonRemoveDeps $metadata_file
+        @pythonInterpreter@ @hook@ "${hookArgs[@]}" --in-place $metadata_file
 
         if (( "${NIX_DEBUG:-0}" >= 1 )); then
             echo "pythonRelaxDepsHook: resulting METADATA for '$wheel':"
