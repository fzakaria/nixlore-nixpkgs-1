From: "Valentin Gagarin" <valentin@gagarin.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] devmode: make reusable
Date: Fri, 08 Nov 2024 18:20:17 +0000
Message-ID: <354556.patch.6689740c1ac3@nixpkgs.nixlore.dev>
In-Reply-To: <354556@nixpkgs.nixlore.dev>
References: <354556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354556/commits/6689740c1ac343b4aae60e98352557a0956e3808
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `devmode` helper made for the Nixpkgs/NixOS manual was exposed wrapped
in `mkShell`, which made it impossible to reuse.

this change strips that wrapper and reproduces it at the call site.

now one can use `devmode` from anywhere Nixpkgs is available:

    devmode = pkgs.callPackage "${pkgs.path}/pkgs/tools/nix/web-devmode.nix" {
      buildArgs = toString ./.;
      open = "/index.html";
    };
---
 doc/doc-support/package.nix    | 13 ++++--
 nixos/doc/manual/shell.nix     |  9 ++--
 pkgs/tools/nix/web-devmode.nix | 78 ++++++++++++++++------------------
 3 files changed, 52 insertions(+), 48 deletions(-)

diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index ca4694f3d11c..5a86f4d220d9 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -5,6 +5,7 @@
   lib,
   stdenvNoCC,
   callPackage,
+  mkShellNoCC,
   documentation-highlighter,
   nixos-render-docs,
   nixpkgs ? { },
@@ -95,10 +96,14 @@ stdenvNoCC.mkDerivation (
 
       pythonInterpreterTable = callPackage ./python-interpreter-table.nix { };
 
-      shell = callPackage ../../pkgs/tools/nix/web-devmode.nix {
-        buildArgs = "./.";
-        open = "/share/doc/nixpkgs/manual.html";
-      };
+      shell =
+        let
+          devmode = callPackage ../../pkgs/tools/nix/web-devmode.nix {
+            buildArgs = "./.";
+            open = "/share/doc/nixpkgs/manual.html";
+          };
+        in
+        mkShellNoCC { packages = [ devmode ]; };
 
       tests.manpage-urls = callPackage ../tests/manpage-urls.nix { };
     };
diff --git a/nixos/doc/manual/shell.nix b/nixos/doc/manual/shell.nix
index 7765358ddb32..1262fdc5583f 100644
--- a/nixos/doc/manual/shell.nix
+++ b/nixos/doc/manual/shell.nix
@@ -6,8 +6,11 @@ let
 
   common = import ./common.nix;
   inherit (common) outputPath indexPath;
+  devmode = pkgs.callPackage ../../../pkgs/tools/nix/web-devmode.nix {
+    buildArgs = "../../release.nix -A manualHTML.${builtins.currentSystem}";
+    open = "/${outputPath}/${indexPath}";
+  };
 in
-pkgs.callPackage ../../../pkgs/tools/nix/web-devmode.nix {
-  buildArgs = "../../release.nix -A manualHTML.${builtins.currentSystem}";
-  open = "/${outputPath}/${indexPath}";
+pkgs.mkShellNoCC {
+  packages = [ devmode ];
 }
diff --git a/pkgs/tools/nix/web-devmode.nix b/pkgs/tools/nix/web-devmode.nix
index 202fa23c2a27..c3cf994df65e 100644
--- a/pkgs/tools/nix/web-devmode.nix
+++ b/pkgs/tools/nix/web-devmode.nix
@@ -1,22 +1,22 @@
 {
   lib,
   findutils,
-  mkShell,
   nodejs_latest,
   parallel,
   rsync,
   watchexec,
   writeShellScriptBin,
   # arguments to `nix-build`, e.g. `"foo.nix -A bar"`
-  buildArgs,
+  buildArgs ? "",
   # what path to open a browser at
-  open,
+  open ? "/index.html",
 }:
 let
   inherit (nodejs_latest.pkgs) live-server;
 
-  error_page = writeShellScriptBin "error_page" ''
-    echo "<!DOCTYPE html>
+  error-page = writeShellScriptBin "error-page" ''
+    cat << EOF
+    <!DOCTYPE html>
     <html>
     <head>
       <style>
@@ -26,7 +26,8 @@ let
       </style>
     </head>
     <body><pre>$1</pre></body>
-    </html>"
+    </html>
+    EOF
   '';
 
   # The following would have been simpler:
@@ -38,7 +39,7 @@ let
   # Using rsync here, instead of `cp`, to get as close to an atomic
   # directory copy operation as possible. `--delay-updates` should
   # also go towards that.
-  build_and_copy = writeShellScriptBin "build_and_copy" ''
+  build-and-copy = writeShellScriptBin "build-and-copy" ''
     set -euxo pipefail
 
     set +e
@@ -49,7 +50,7 @@ let
     if [ $exit_status -eq 0 ];
     then
       # setting permissions to be able to clean up
-      ${lib.getBin rsync}/bin/rsync \
+      ${lib.getExe rsync} \
         --recursive \
         --chmod=u=rwX \
         --delete-before \
@@ -58,10 +59,10 @@ let
         $serve/
     else
       set +x
-      ${lib.getBin error_page}/bin/error_page "$stderr" > $error_page_absolute
+      ${lib.getExe error-page} "$stderr" > $error_page_absolute
       set -x
 
-      ${lib.getBin findutils}/bin/find $serve \
+      ${lib.getExe findutils} $serve \
         -type f \
         ! -name $error_page_relative \
         -delete
@@ -72,20 +73,20 @@ let
   watcher = writeShellScriptBin "watcher" ''
     set -euxo pipefail
 
-    ${lib.getBin watchexec}/bin/watchexec \
+    ${lib.getExe watchexec} \
       --shell=none \
       --restart \
       --print-events \
-      ${lib.getBin build_and_copy}/bin/build_and_copy
+      ${lib.getExe build-and-copy}
   '';
 
-  # A Rust alternative to live-server exists, but it was not in nixpkgs.
+  # A Rust alternative to live-server exists, but it fails to open the temporary directory.
   # `--no-css-inject`: without this it seems that only CSS is auto-reloaded.
   # https://www.npmjs.com/package/live-server
   server = writeShellScriptBin "server" ''
     set -euxo pipefail
 
-    ${lib.getBin live-server}/bin/live-server \
+    ${lib.getExe' live-server "live-server"} \
       --host=127.0.0.1 \
       --verbose \
       --no-css-inject \
@@ -93,34 +94,29 @@ let
       --open=${open} \
       $serve
   '';
+in
+writeShellScriptBin "devmode" ''
+  set -euxo pipefail
 
-  devmode = writeShellScriptBin "devmode" ''
-    set -euxo pipefail
-
-    function handle_exit {
-      rm -rf "$tmpdir"
-    }
+  function handle_exit {
+    rm -rf "$tmpdir"
+  }
 
-    tmpdir=$(mktemp -d)
-    trap handle_exit EXIT
+  tmpdir=$(mktemp -d)
+  trap handle_exit EXIT
 
-    export out_link="$tmpdir/result"
-    export serve="$tmpdir/serve"
-    mkdir $serve
-    export error_page_relative=error.html
-    export error_page_absolute=$serve/$error_page_relative
-    ${lib.getBin error_page}/bin/error_page "building …" > $error_page_absolute
+  export out_link="$tmpdir/result"
+  export serve="$tmpdir/serve"
+  mkdir $serve
+  export error_page_relative=error.html
+  export error_page_absolute=$serve/$error_page_relative
+  ${lib.getExe error-page} "building …" > $error_page_absolute
 
-    ${lib.getBin parallel}/bin/parallel \
-      --will-cite \
-      --line-buffer \
-      --tagstr '{/}' \
-      ::: \
-      "${lib.getBin watcher}/bin/watcher" \
-      "${lib.getBin server}/bin/server"
-  '';
-in
-mkShell {
-  name = "web-devmode";
-  packages = [ devmode ];
-}
+  ${lib.getExe parallel} \
+    --will-cite \
+    --line-buffer \
+    --tagstr '{/}' \
+    ::: \
+    "${lib.getExe watcher}" \
+    "${lib.getExe server}"
+''
