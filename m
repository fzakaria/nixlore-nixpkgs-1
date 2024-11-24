From: "magic_rb" <richard@brezak.sk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Distinguish between a Python venv or not by environment variable
Date: Sun, 24 Nov 2024 22:08:56 +0000
Message-ID: <358823.patch.0541966707a8@nixpkgs.nixlore.dev>
In-Reply-To: <358823@nixpkgs.nixlore.dev>
References: <358823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358823/commits/0541966707a8ca882ecbd2dc10a8336856e60c00
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: magic_rb <richard@brezak.sk>
---
 .../interpreters/python/cpython/default.nix            |  2 --
 pkgs/development/interpreters/python/wrap-python.nix   |  6 ++++--
 pkgs/development/interpreters/python/wrapper.nix       | 10 +++++-----
 3 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 456bda8c1740..c6ea932ce5ba 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -516,8 +516,6 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
     '' + optionalString stripTests ''
     # Strip tests
     rm -R $out/lib/python*/test $out/lib/python*/**/test{,s}
-    '' + optionalString includeSiteCustomize ''
-
     '' + optionalString stripBytecode ''
     # Determinism: deterministic bytecode
     # First we delete all old bytecode.
diff --git a/pkgs/development/interpreters/python/wrap-python.nix b/pkgs/development/interpreters/python/wrap-python.nix
index 8817d091a283..0d7353f43dfe 100644
--- a/pkgs/development/interpreters/python/wrap-python.nix
+++ b/pkgs/development/interpreters/python/wrap-python.nix
@@ -35,8 +35,10 @@ makePythonHook {
           import sys
           import site
           import functools
-          sys.argv[0] = '"'$(readlink -f "$f")'"'
-          functools.reduce(lambda k, p: site.addsitedir(p, k), ['"$([ -n "$program_PYTHONPATH" ] && (echo "'$program_PYTHONPATH'" | sed "s|:|','|g") || true)"'], site._init_pathinfo())
+          import os
+          _nix_direct = os.environ.pop("NIX_PYTHON_IN_ENV", None) != "true"
+          sys.argv[0] = '"'$(readlink -f "$f")'"' if _nix_direct else sys.argv[0]
+          functools.reduce(lambda k, p: site.addsitedir(p, k), ['"$([ -n "$program_PYTHONPATH" ] && (echo "'$program_PYTHONPATH'" | sed "s|:|','|g") || true)"'], site._init_pathinfo()) if _nix_direct else None
         '';
 
       in ''
diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
index aa568a01b1b0..e00eb0e6eb7c 100644
--- a/pkgs/development/interpreters/python/wrapper.nix
+++ b/pkgs/development/interpreters/python/wrapper.nix
@@ -35,8 +35,6 @@ let
       fi
       mkdir -p "$out/bin"
 
-      rm -f $out/bin/.*-wrapped
-
       for path in ${lib.concatStringsSep " " paths}; do
         if [ -d "$path/bin" ]; then
           cd "$path/bin"
@@ -44,9 +42,11 @@ let
             if [ -f "$prg" ]; then
               rm -f "$out/bin/$prg"
               if [ -x "$prg" ]; then
-                if [ -f ".$prg-wrapped" ]; then
-                  echo "#!${pythonExecutable}" > "$out/bin/$prg"
-                  sed -e '1d' -e '3d' ".$prg-wrapped" >> "$out/bin/$prg"
+                if [ -f ".$prg-wrapped" ] && ( cat ".$prg-wrapped" | head -n 1 | grep -q "python" ) ; then
+                  echo "#!${pythonExecutable}" >> "$out/bin/$prg"
+                  echo "import os" >> "$out/bin/$prg"
+                  echo 'os.environ["NIX_PYTHON_IN_ENV"] = "true"' >> "$out/bin/$prg"
+                  cat ".$prg-wrapped" >> "$out/bin/$prg"
                   chmod +x "$out/bin/$prg"
                 else
                   makeWrapper "$path/bin/$prg" "$out/bin/$prg" --inherit-argv0 --resolve-argv0 ${lib.optionalString (!permitUserSite) ''--set PYTHONNOUSERSITE "true"''} ${lib.concatStringsSep " " makeWrapperArgs}
