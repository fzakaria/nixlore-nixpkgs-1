From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] setup-hooks: add auto-patch-pc-hook
Date: Sun, 30 Mar 2025 13:18:53 +0000
Message-ID: <394607.patch.bc134ba16ce1@nixpkgs.nixlore.dev>
In-Reply-To: <394607@nixpkgs.nixlore.dev>
References: <394607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394607/commits/bc134ba16ce1ed1a8f5b5f6b0aa18b84d710057c
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/patch-pc.py | 52 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            | 30 +++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/patch-pc.py

diff --git a/pkgs/build-support/setup-hooks/patch-pc.py b/pkgs/build-support/setup-hooks/patch-pc.py
new file mode 100644
index 000000000000..e421a29edd9e
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/patch-pc.py
@@ -0,0 +1,52 @@
+# Replaces dependencies in pc files with their absolute paths
+#
+# Usage: python patch-pc.py /path/to/pkgconf libfoo.pc
+# The tool writes patched .pc file to the stdout
+
+from subprocess import run
+import sys
+import re
+
+LINE_SEP = re.compile(r"(?<!\\)\n")
+
+pkgconf_bin = sys.argv[1]
+pc_file = sys.argv[2]
+
+
+def run_pkgconf(*args: str) -> str:
+    result = run([pkgconf_bin, *args], capture_output=True, check=True)
+    return result.stdout.decode().rstrip()
+
+
+def get_path(name: str) -> str:
+    return run_pkgconf("--path", name)
+
+
+def list_requires(file: str, private: bool) -> list[str]:
+    return run_pkgconf(
+        f"--print-requires{"-private" if private else ""}", file
+    ).splitlines()
+
+
+def transform_dep_spec(dep_spec: str) -> str:
+    def escape(s: str) -> str:
+        return s.replace("#", "\\#")
+
+    [name, *version_spec] = dep_spec.split(" ")
+    return " ".join(escape(s) for s in [get_path(name), *version_spec])
+
+
+def print_requires(file: str, private: bool):
+    requires = (transform_dep_spec(dep) for dep in list_requires(file, private))
+    print(f"Requires{".private" if private else ""}:", ", ".join(requires))
+
+
+with open(pc_file, "r") as f:
+    for line in LINE_SEP.split(f.read()):
+        if line.lstrip().startswith("Requires:"):
+            print_requires(pc_file, private=False)
+        elif line.lstrip().startswith("Requires.private:"):
+            print_requires(pc_file, private=True)
+        else:
+            print(line)
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c7054aa4ad4..be265ae57e5f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1000,6 +1000,36 @@ with pkgs;
     ];
   } ../build-support/setup-hooks/validate-pkg-config.sh;
 
+  autoPatchPcHook =
+    makeSetupHook
+      {
+        name = "auto-patch-pc-hook";
+        propagatedBuildInputs = [ pkg-config ];
+      }
+      (
+        writeScript "patch-pc.sh" ''
+          fixupOutputHooks+=(autoPatchPcHook)
+
+          autoPatchPcHook() (
+              # Some packages list their own libraries as deps, they should be searched first in case of cyclic deps
+              export PKG_CONFIG_PATH_${pkgconf.suffixSalt}="$prefix/lib/pkgconfig:$prefix/share/pkgconfig:$PKG_CONFIG_PATH"
+
+              shopt -s nullglob
+              for pc in $prefix/{lib,lib64,share}/pkgconfig/*.pc; do
+                  echo Fixing require paths in $pc file
+
+                  if ! ${lib.getExe python3Minimal} \
+                    ${../build-support/setup-hooks/patch-pc.py} \
+                    ${lib.getExe pkgconf} "$pc" > "$pc.patched"; then
+                      exit 1
+                  fi
+                  mv "$pc.patched" "$pc"
+              done
+          )
+
+        ''
+      );
+
   #package writers
   writers = callPackage ../build-support/writers { };
 
