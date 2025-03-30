From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] autoPatchPkgConfigHook: Change to automatically propagating deps
Date: Sun, 30 Mar 2025 13:30:59 +0000
Message-ID: <394610.patch.331d1c94cf52@nixpkgs.nixlore.dev>
In-Reply-To: <394610@nixpkgs.nixlore.dev>
References: <394610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394610/commits/331d1c94cf52347bfb3ed83fa23b81ec9aaf2749
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/au/autoPatchPkgConfigHook/hook.sh | 22 +++++++---
 .../au/autoPatchPkgConfigHook/patch-pc.py     | 43 +++++--------------
 2 files changed, 25 insertions(+), 40 deletions(-)

diff --git a/pkgs/by-name/au/autoPatchPkgConfigHook/hook.sh b/pkgs/by-name/au/autoPatchPkgConfigHook/hook.sh
index 0e2272c113ec..901e70c90886 100644
--- a/pkgs/by-name/au/autoPatchPkgConfigHook/hook.sh
+++ b/pkgs/by-name/au/autoPatchPkgConfigHook/hook.sh
@@ -10,16 +10,24 @@ autoPatchPcHook() (
     local -r PKG_CONFIG_PATH_@suffixSalt@="$devOut/lib/pkgconfig:$devOut/share/pkgconfig:$devOut/lib64/pkgconfig:$PKG_CONFIG_PATH_@suffixSalt@"
     export PKG_CONFIG_PATH_@suffixSalt@
 
+    # Assoc. array used for deduplication
+    local -A propagated_paths=()
+    local path trimmed_path
+
     shopt -s nullglob
     for pc in "$devOut/"{lib,lib64,share}/pkgconfig/*.pc; do
-        echo "Fixing Require paths in '$pc'"
+        echo "Propagating pkg-config modules '$pc'"
 
-        if ! python3 "@PATCH_PC_SCRIPT@" "$pc" > "$pc.patched"; then
-            cat "$pc.patched"
-            echo "Fixing pkg-config paths failed! Are all required dependcies in build closure?"
-            exit 1
-        fi
-        mv -fT -- "$pc.patched" "$pc"
+        while IFS= read -r -d '' path; do
+          if [[ -n "$path" ]]; then
+            # Trimmed to the base nix store path, as specific pkg-config
+            # files do not need to be listed for propagation
+            trimmed_path = "$(echo "$trim" | cut -d'/' -f1-4)"
+            propagated_paths["$trimmed_path"]=1
+          fi
+        done < <(python3 "@PATCH_PC_SCRIPT@" "$pc" > "$pc.patched")
     done
+
+    concatTo propagatedBuildInputs "${!propagated_paths[@]}"
 )
 
diff --git a/pkgs/by-name/au/autoPatchPkgConfigHook/patch-pc.py b/pkgs/by-name/au/autoPatchPkgConfigHook/patch-pc.py
index 20d380312399..1b0c0695b4ff 100644
--- a/pkgs/by-name/au/autoPatchPkgConfigHook/patch-pc.py
+++ b/pkgs/by-name/au/autoPatchPkgConfigHook/patch-pc.py
@@ -32,12 +32,7 @@ def run_pkgconf(*args: str) -> str:
 # Use --variable=pcfiledir to get the dir, then append the name and extension.
 # This is backwards compatible with pkg-config
 def get_path(name: str) -> str:
-    maybe_path = Path(name)  # Files we already patched will be absolute paths
-    dir = run_pkgconf("--variable=pcfiledir", name)
-    if maybe_path.is_absolute():
-        return dir + f"/{maybe_path.name}"
-    else:
-        return run_pkgconf("--variable=pcfiledir", name) + f"/{name}.pc"
+    return run_pkgconf("--variable=pcfiledir", name) + f"/{name}.pc"
 
 
 # Get the requires list. Notably this ignores items that
@@ -48,40 +43,22 @@ def list_requires(file: str, private: bool) -> list[str]:
         f"--print-requires{'-private' if private else ''}", file
     ).splitlines()
 
-
-def transform_dep_spec(dep_spec: str) -> str:
-    # This does several things:
-    #
-    # 1. Split the module SPEC into module and version
-    # 2. Get the absolute path to the module file
-    # 3. Escape any '#' that may appear with \
-    # https://github.com/pkgconf/pkgconf/issues/215#issuecomment-801324307
-    # 4. Rejoins to module path + version spec
-    def escape(s: str) -> str:
-        return s.replace("#", "\\#")
-
-    [name, *version_spec] = dep_spec.split(" ")
-    return " ".join(escape(s) for s in [get_path(name), *version_spec])
-
-
-# Takes in a requires line, and outputs a new line that is only
-# absolute paths
-def require_to_path(file: str, private: bool) -> str:
-    requires = (transform_dep_spec(dep) for dep in list_requires(file, private))
-    return "Requires" + (".private: " if private else ": ") + ", ".join(requires)
-
-
+# For each file, print a newline-seperated of the paths to the pkg-config files.
 def main(pc_file: str):
     with open(pc_file, "r") as f:
         for line in LINE_SEP.split(f.read()):
             if line.lstrip().startswith("Requires:"):
-                print(require_to_path(pc_file, False))
+                private = False
             elif line.lstrip().startswith("Requires.private:"):
-                print(require_to_path(pc_file, True))
+                private = True
             elif line.lstrip().startswith("Requires.internal:"):
-                print(require_to_path(pc_file, True))
+                private = True
             else:
-                print(line)
+                continue
+
+            modules = list_requires(pc_file, False)
+            paths = map(get_path, modules)
+            print("\0".join(paths))
 
 
 if __name__ == "__main__":
