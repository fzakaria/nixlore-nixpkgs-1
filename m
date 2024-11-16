From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos-rebuild-ng: add devShell
Date: Sat, 16 Nov 2024 13:48:04 +0000
Message-ID: <356468.patch.a8b2af2a1201@nixpkgs.nixlore.dev>
In-Reply-To: <356468@nixpkgs.nixlore.dev>
References: <356468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356468/commits/a8b2af2a12012158bac9d8fd6196855c24df3b17
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild-ng/README.md    | 32 +++++++++
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix  | 65 ++++++++++---------
 .../src/nixos_rebuild/__init__.py             |  4 --
 .../src/nixos_rebuild/__main__.py             |  4 ++
 4 files changed, 71 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__main__.py

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/README.md b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
index 2be78b6f3b4c..f023c949c1ef 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/README.md
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/README.md
@@ -53,6 +53,38 @@ an attempt of the rewrite.
 
 And use `nixos-rebuild-ng` instead of `nixos-rebuild`.
 
+## Development
+
+Run:
+
+```console
+nix-build -A nixos-rebuild-ng.tests.ci
+```
+
+The command above will run the unit tests and linters, and also check if the
+code is formatted. However, sometimes is more convenient to run just a few
+tests to debug, in this case you can run:
+
+```console
+nix-shell -A nixos-rebuild-ng.devShell
+```
+
+The command above should automatically put you inside `src` directory, and you
+can run:
+
+```console
+# run program
+python -m nixos_rebuild
+# run tests
+python -m pytest
+# check types
+mypy .
+# fix lint issues
+ruff check --fix .
+# format code
+ruff format .
+```
+
 ## Current caveats
 
 - For now we will install it in `nixos-rebuild-ng` path by default, to avoid
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index ecb6fa7d1fd3..a680d9a13887 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -1,9 +1,9 @@
 {
   lib,
   installShellFiles,
+  mkShell,
   nix,
   nixos-rebuild,
-  nixos-rebuild-ng,
   python3,
   runCommand,
   withNgSuffix ? true,
@@ -60,37 +60,42 @@ python3.pkgs.buildPythonApplication rec {
 
   pytestFlagsArray = [ "-vv" ];
 
-  # NOTE: this is a CI test rather than a build-time test because we want to
-  # keep the build closures small
-  passthru.tests = {
-    ci =
-      runCommand "${pname}-ci"
-        {
-          nativeBuildInputs = [
-            nixos-rebuild-ng # to trigger build
-            (python3.withPackages (
-              ps: with ps; [
-                mypy
-                pytest
-                ruff
-                types-tabulate
-              ]
-            ))
-          ];
-        }
-        ''
-          export RUFF_CACHE_DIR="$(mktemp -d)"
+  passthru =
+    let
+      python-with-pkgs = python3.withPackages (
+        ps: with ps; [
+          mypy
+          pytest
+          ruff
+          types-tabulate
+          # dependencies
+          tabulate
+        ]
+      );
+    in
+    {
+      devShell = mkShell {
+        packages = [ python-with-pkgs ];
+        shellHook = ''
+          cd pkgs/by-name/ni/nixos-rebuild-ng/src || true
+        '';
+      };
 
-          echo -e "\x1b[32m## run mypy\x1b[0m"
-          mypy ${src}
-          echo -e "\x1b[32m## run ruff\x1b[0m"
-          ruff check ${src}
-          echo -e "\x1b[32m## run ruff format\x1b[0m"
-          ruff format --check ${src}
+      # NOTE: this is a passthru test rather than a build-time test because we
+      # want to keep the build closures small
+      tests.ci = runCommand "${pname}-ci" { nativeBuildInputs = [ python-with-pkgs ]; } ''
+        export RUFF_CACHE_DIR="$(mktemp -d)"
 
-          touch $out
-        '';
-  };
+        echo -e "\x1b[32m## run mypy\x1b[0m"
+        mypy ${src}
+        echo -e "\x1b[32m## run ruff\x1b[0m"
+        ruff check ${src}
+        echo -e "\x1b[32m## run ruff format\x1b[0m"
+        ruff format --check ${src}
+
+        touch $out
+      '';
+    };
 
   meta = {
     description = "Rebuild your NixOS configuration and switch to it, on local hosts and remote";
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
index 51a93527dba3..777cf05a07dd 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
@@ -231,7 +231,3 @@ def main() -> None:
             raise ex
         else:
             sys.exit(str(ex))
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__main__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__main__.py
new file mode 100644
index 000000000000..868d99efc3c4
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__main__.py
@@ -0,0 +1,4 @@
+from . import main
+
+if __name__ == "__main__":
+    main()
