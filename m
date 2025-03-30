From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] setup-hooks: add auto-patch-pc-hook
Date: Sun, 30 Mar 2025 13:30:58 +0000
Message-ID: <394610.patch.ad495e567fb3@nixpkgs.nixlore.dev>
In-Reply-To: <394610@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610/commits/ad495e567fb318ee9f7d856921a54b9b76da8f2b
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/autoPatchPkgConfigHook.section.md   | 12 +++
 doc/nav.json                                  |  4 +
 doc/redirects.json                            |  3 +
 .../by-name/au/autoPatchPkgConfigHook/hook.sh | 25 ++++++
 .../au/autoPatchPkgConfigHook/package.nix     | 31 +++++++
 .../au/autoPatchPkgConfigHook/patch-pc.py     | 88 +++++++++++++++++++
 pkgs/by-name/gl/glib/package.nix              |  2 +
 7 files changed, 165 insertions(+)
 create mode 100644 doc/hooks/autoPatchPkgConfigHook.section.md
 create mode 100644 pkgs/by-name/au/autoPatchPkgConfigHook/hook.sh
 create mode 100644 pkgs/by-name/au/autoPatchPkgConfigHook/package.nix
 create mode 100644 pkgs/by-name/au/autoPatchPkgConfigHook/patch-pc.py

diff --git a/doc/hooks/autoPatchPkgConfigHook.section.md b/doc/hooks/autoPatchPkgConfigHook.section.md
new file mode 100644
index 000000000000..e76961cbe0a8
--- /dev/null
+++ b/doc/hooks/autoPatchPkgConfigHook.section.md
@@ -0,0 +1,12 @@
+# autoPatchPkgConfigHook {#auto-patch-pkg-config-hook}
+
+The `autoPatchPkgConfigHook` hook replaces all packages listed in `Requires` and
+`Requires.private` fields with absolute paths to their pkg-config files. This
+effectively means that dependency resolution by `pkg-config` is moved from the
+build phase of the dependent package to the build phase of the dependency which
+is important since the dependent package may not be aware of its transitive
+dependencies.
+
+You should use this hook if your package produces pkg-config files with
+non-empty `Requires` or `Requires.private` fields. To use it simply add it to
+the `nativeBuildInputs`.
diff --git a/doc/nav.json b/doc/nav.json
index 92b3e8629753..9b61ad3b2a80 100644
--- a/doc/nav.json
+++ b/doc/nav.json
@@ -429,6 +429,10 @@
                   "id": "autopatchelf",
                   "file": "hooks/autopatchelf.section.md"
                 },
+                {
+                  "id": "autopatchpc",
+                  "file": "hooks/autoPatchPkgConfigHook.section.md"
+                },
                 {
                   "id": "aws-c-common",
                   "file": "hooks/aws-c-common.section.md"
diff --git a/doc/redirects.json b/doc/redirects.json
index 67a01bbf7073..96c21fc0f1f0 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -1,4 +1,7 @@
 {
+  "auto-patch-pkg-config-hook": [
+    "index.html#auto-patch-pkg-config-hook"
+  ],
   "chap-build-helpers-finalAttrs": [
     "index.html#chap-build-helpers-finalAttrs"
   ],
diff --git a/pkgs/by-name/au/autoPatchPkgConfigHook/hook.sh b/pkgs/by-name/au/autoPatchPkgConfigHook/hook.sh
new file mode 100644
index 000000000000..0e2272c113ec
--- /dev/null
+++ b/pkgs/by-name/au/autoPatchPkgConfigHook/hook.sh
@@ -0,0 +1,25 @@
+if [[ -z "${dontAutoPatchPkgConfig:-}" ]]; then
+  fixupOutputHooks+=(autoPatchPcHook)
+fi
+
+autoPatchPcHook() (
+    # Where the pkg-config files are
+    local -r devOut="${!outputDev}"
+
+    # Some packages list their own libraries as deps, they should be searched first in case of cyclic deps
+    local -r PKG_CONFIG_PATH_@suffixSalt@="$devOut/lib/pkgconfig:$devOut/share/pkgconfig:$devOut/lib64/pkgconfig:$PKG_CONFIG_PATH_@suffixSalt@"
+    export PKG_CONFIG_PATH_@suffixSalt@
+
+    shopt -s nullglob
+    for pc in "$devOut/"{lib,lib64,share}/pkgconfig/*.pc; do
+        echo "Fixing Require paths in '$pc'"
+
+        if ! python3 "@PATCH_PC_SCRIPT@" "$pc" > "$pc.patched"; then
+            cat "$pc.patched"
+            echo "Fixing pkg-config paths failed! Are all required dependcies in build closure?"
+            exit 1
+        fi
+        mv -fT -- "$pc.patched" "$pc"
+    done
+)
+
diff --git a/pkgs/by-name/au/autoPatchPkgConfigHook/package.nix b/pkgs/by-name/au/autoPatchPkgConfigHook/package.nix
new file mode 100644
index 000000000000..a3b4e1b31142
--- /dev/null
+++ b/pkgs/by-name/au/autoPatchPkgConfigHook/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  makeSetupHook,
+  python3Minimal,
+  replaceVars,
+  glib,
+  pkgconf,
+}:
+makeSetupHook {
+  name = "auto-patch-pkg-config-hook";
+  propagatedBuildInputs = [
+    python3Minimal
+  ];
+
+  substitutions = {
+    inherit (pkgconf) suffixSalt;
+    PATCH_PC_SCRIPT = replaceVars ./patch-pc.py {
+      PKG_CONFIG_BIN = lib.getExe pkgconf;
+    };
+  };
+
+  # Pretty exntensive usage, decent test
+  passthru.tests.glib = glib;
+
+  meta = {
+    license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers.RossSmyth
+    ];
+  };
+} ./hook.sh
diff --git a/pkgs/by-name/au/autoPatchPkgConfigHook/patch-pc.py b/pkgs/by-name/au/autoPatchPkgConfigHook/patch-pc.py
new file mode 100644
index 000000000000..20d380312399
--- /dev/null
+++ b/pkgs/by-name/au/autoPatchPkgConfigHook/patch-pc.py
@@ -0,0 +1,88 @@
+# Replaces dependencies in pc files with their absolute paths
+#
+# Usage: python patch-pc.py /path/to/pkgconf libfoo.pc
+# The tool writes patched .pc file to the stdout
+
+from subprocess import check_output
+from pathlib import Path
+import sys
+import re
+
+# pkg-config stanzas can extend across lines. For example:
+#
+# Requires: thing1, \
+#     thing2, \
+#     thing3
+# Cflags: blah
+#
+# https://github.com/pkgconf/pkgconf/blob/d81b4731d6efb33ad971a7936be449d705bb1ae9/tests/lib-sbom/meta_package.pc#L5
+LINE_SEP = re.compile(r"(?<!\\)\n")
+
+# Make it a template just to make
+# sure we don't pick up something from the
+# derivation environment
+pkgconf_bin = "@PKG_CONFIG_BIN@"
+
+
+def run_pkgconf(*args: str) -> str:
+    result = check_output([pkgconf_bin, "--print-errors", *args], text=True)
+    return result.rstrip()
+
+
+# Use --variable=pcfiledir to get the dir, then append the name and extension.
+# This is backwards compatible with pkg-config
+def get_path(name: str) -> str:
+    maybe_path = Path(name)  # Files we already patched will be absolute paths
+    dir = run_pkgconf("--variable=pcfiledir", name)
+    if maybe_path.is_absolute():
+        return dir + f"/{maybe_path.name}"
+    else:
+        return run_pkgconf("--variable=pcfiledir", name) + f"/{name}.pc"
+
+
+# Get the requires list. Notably this ignores items that
+# are commented out
+# https://github.com/pkgconf/pkgconf/blob/d81b4731d6efb33ad971a7936be449d705bb1ae9/tests/lib1/comments-in-fields.pc#L5
+def list_requires(file: str, private: bool) -> list[str]:
+    return run_pkgconf(
+        f"--print-requires{'-private' if private else ''}", file
+    ).splitlines()
+
+
+def transform_dep_spec(dep_spec: str) -> str:
+    # This does several things:
+    #
+    # 1. Split the module SPEC into module and version
+    # 2. Get the absolute path to the module file
+    # 3. Escape any '#' that may appear with \
+    # https://github.com/pkgconf/pkgconf/issues/215#issuecomment-801324307
+    # 4. Rejoins to module path + version spec
+    def escape(s: str) -> str:
+        return s.replace("#", "\\#")
+
+    [name, *version_spec] = dep_spec.split(" ")
+    return " ".join(escape(s) for s in [get_path(name), *version_spec])
+
+
+# Takes in a requires line, and outputs a new line that is only
+# absolute paths
+def require_to_path(file: str, private: bool) -> str:
+    requires = (transform_dep_spec(dep) for dep in list_requires(file, private))
+    return "Requires" + (".private: " if private else ": ") + ", ".join(requires)
+
+
+def main(pc_file: str):
+    with open(pc_file, "r") as f:
+        for line in LINE_SEP.split(f.read()):
+            if line.lstrip().startswith("Requires:"):
+                print(require_to_path(pc_file, False))
+            elif line.lstrip().startswith("Requires.private:"):
+                print(require_to_path(pc_file, True))
+            elif line.lstrip().startswith("Requires.internal:"):
+                print(require_to_path(pc_file, True))
+            else:
+                print(line)
+
+
+if __name__ == "__main__":
+    main(sys.argv[1])
diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index 1d6b21a8d5ad..7a7f01fd1600 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -24,6 +24,7 @@
   # use util-linuxMinimal to avoid circular dependency (util-linux, systemd, glib)
   util-linuxMinimal,
   buildPackages,
+  autoPatchPkgConfigHook,
 
   # this is just for tests (not in the closure of any regular package)
   glib,
@@ -190,6 +191,7 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
+    autoPatchPkgConfigHook
     perl
     python3
     gettext
