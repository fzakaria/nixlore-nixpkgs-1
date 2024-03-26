From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] darwin: fixDylibReferences hook, like autopatchelf
Date: Tue, 26 Mar 2024 03:28:36 +0000
Message-ID: <299088.patch.49250ca93047@nixpkgs.nixlore.dev>
In-Reply-To: <299088@nixpkgs.nixlore.dev>
References: <299088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299088/commits/49250ca93047457ca1403901c45e664230debfe3
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-dylib-references-in-binaries.sh       | 47 +++++++++++++++++++
 pkgs/top-level/darwin-packages.nix            |  5 ++
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/os-specific/darwin/fix-dylib-references-in-binaries.sh

diff --git a/pkgs/os-specific/darwin/fix-dylib-references-in-binaries.sh b/pkgs/os-specific/darwin/fix-dylib-references-in-binaries.sh
new file mode 100644
index 000000000000..d22308172db4
--- /dev/null
+++ b/pkgs/os-specific/darwin/fix-dylib-references-in-binaries.sh
@@ -0,0 +1,47 @@
+# A setup-hook for Darwin that acts like auto patchelf: for any executable in
+# $out/bin, for any dynamic libraries it depends on which don’t have a full
+# path, this hook looks for those libraries in all this package’s dependencies
+# (and in this package’s own lib folder).
+
+# First, for every dependency that has a /lib/ dir, put it in a search path.
+fixDarwinDylibReferencesHook() {
+    addToSearchPath FIX_DYNLIB_PATH "$1/lib"
+}
+addEnvHooks "$targetOffset" fixDarwinDylibReferencesHook
+
+# After which, in a fixup phase, find every binary and search that path for
+# unresolved libraries.
+fixupOutputHooks+=('fixDarwinDylibReferences')
+
+fixDarwinDylibReferencesBin() {
+    bin="$1"
+    # “Handle” errors by just bailing on this file, which is equivalent to
+    # iterating over empty output, because this tool prints errors on stderr not
+    # stdout.
+    (otool -L "$bin" 2>/dev/null | tail -n +2 || true) | while read libpath rest ; do
+        if [[ "$libpath" != /* ]]; then
+            # This is not an absolute path: try to find it in our
+            # dependencies
+            libname="$(basename "$libpath")"
+            # How to handle $lib?
+            IFS=: read -a dirs <<<"$out/lib:$FIX_DYNLIB_PATH"
+            for dir in "${dirs[@]}"; do
+                # Only check for the raw lib name because the path is
+                # usually just some build-dependent cruft. We are looking
+                # for libs directly here.
+                if [[ -f "$dir/$libname" ]]; then
+                    install_name_tool -change "$libpath" "$dir/$libname" "$bin"
+                    break
+                fi
+            done
+        fi
+    done
+}
+
+fixDarwinDylibReferences() {
+    if [[ -d "$prefix/bin" ]]; then
+        find "$prefix/bin" -type f -executable -print0 | while IFS= read -r -d $'\0' bin; do
+            fixDarwinDylibReferencesBin "$bin"
+        done
+    fi
+}
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index a6c98831eee6..7555d7a25307 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -133,6 +133,11 @@ impure-cmds // appleSourcePackages // chooseLibs // {
 
   darwin-stubs = callPackage ../os-specific/darwin/darwin-stubs { };
 
+  fixDylibReferences = pkgs.makeSetupHook {
+    name = "fix-darwin-dylib-references-hook";
+    substitutions = { inherit (pkgs.binutils) targetPrefix; };
+  } ../os-specific/darwin/fix-dylib-references-in-binaries.sh;
+
   print-reexports = callPackage ../os-specific/darwin/print-reexports { };
 
   rewrite-tbd = callPackage ../os-specific/darwin/rewrite-tbd { };
