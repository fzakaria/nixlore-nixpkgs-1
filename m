From: "Valentin Gagarin" <valentin@gagarin.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] devmode: move to pkgs/by-name
Date: Fri, 08 Nov 2024 18:20:18 +0000
Message-ID: <354556.patch.0ca0659136fe@nixpkgs.nixlore.dev>
In-Reply-To: <354556@nixpkgs.nixlore.dev>
References: <354556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354556/commits/0ca0659136fec2e3d51534cb966fe78834bd72db
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now one can use `devmode` from anywhere Nixpkgs is available:

    devmode = pkgs.devmode.override {
      buildArgs = toString ./.;
      open = "/index.html";
    };
---
 doc/doc-support/package.nix         |   5 +-
 nixos/doc/manual/shell.nix          |   2 +-
 pkgs/by-name/de/devmode/package.nix | 122 ++++++++++++++++++++++++++++
 pkgs/tools/nix/web-devmode.nix      | 122 ----------------------------
 4 files changed, 126 insertions(+), 125 deletions(-)
 create mode 100644 pkgs/by-name/de/devmode/package.nix
 delete mode 100644 pkgs/tools/nix/web-devmode.nix

diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index 5a86f4d220d9..e763f82efd7c 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -5,6 +5,7 @@
   lib,
   stdenvNoCC,
   callPackage,
+  devmode,
   mkShellNoCC,
   documentation-highlighter,
   nixos-render-docs,
@@ -98,12 +99,12 @@ stdenvNoCC.mkDerivation (
 
       shell =
         let
-          devmode = callPackage ../../pkgs/tools/nix/web-devmode.nix {
+          devmode' = devmode.override {
             buildArgs = "./.";
             open = "/share/doc/nixpkgs/manual.html";
           };
         in
-        mkShellNoCC { packages = [ devmode ]; };
+        mkShellNoCC { packages = [ devmode' ]; };
 
       tests.manpage-urls = callPackage ../tests/manpage-urls.nix { };
     };
diff --git a/nixos/doc/manual/shell.nix b/nixos/doc/manual/shell.nix
index 1262fdc5583f..aeec93118fc0 100644
--- a/nixos/doc/manual/shell.nix
+++ b/nixos/doc/manual/shell.nix
@@ -6,7 +6,7 @@ let
 
   common = import ./common.nix;
   inherit (common) outputPath indexPath;
-  devmode = pkgs.callPackage ../../../pkgs/tools/nix/web-devmode.nix {
+  devmode = pkgs.devmode.override {
     buildArgs = "../../release.nix -A manualHTML.${builtins.currentSystem}";
     open = "/${outputPath}/${indexPath}";
   };
diff --git a/pkgs/by-name/de/devmode/package.nix b/pkgs/by-name/de/devmode/package.nix
new file mode 100644
index 000000000000..c3cf994df65e
--- /dev/null
+++ b/pkgs/by-name/de/devmode/package.nix
@@ -0,0 +1,122 @@
+{
+  lib,
+  findutils,
+  nodejs_latest,
+  parallel,
+  rsync,
+  watchexec,
+  writeShellScriptBin,
+  # arguments to `nix-build`, e.g. `"foo.nix -A bar"`
+  buildArgs ? "",
+  # what path to open a browser at
+  open ? "/index.html",
+}:
+let
+  inherit (nodejs_latest.pkgs) live-server;
+
+  error-page = writeShellScriptBin "error-page" ''
+    cat << EOF
+    <!DOCTYPE html>
+    <html>
+    <head>
+      <style>
+        @media (prefers-color-scheme: dark) {
+          :root { filter: invert(100%); }
+        }
+      </style>
+    </head>
+    <body><pre>$1</pre></body>
+    </html>
+    EOF
+  '';
+
+  # The following would have been simpler:
+  # 1. serve from `$serve`
+  # 2. pass each build a `--out-link $serve/result`
+  # But that way live-server does not seem to detect changes and therefore no
+  # auto-reloads occur.
+  # Instead, we copy the contents of each build to the `$serve` directory.
+  # Using rsync here, instead of `cp`, to get as close to an atomic
+  # directory copy operation as possible. `--delay-updates` should
+  # also go towards that.
+  build-and-copy = writeShellScriptBin "build-and-copy" ''
+    set -euxo pipefail
+
+    set +e
+    stderr=$(2>&1 nix-build --out-link $out_link ${buildArgs})
+    exit_status=$?
+    set -e
+
+    if [ $exit_status -eq 0 ];
+    then
+      # setting permissions to be able to clean up
+      ${lib.getExe rsync} \
+        --recursive \
+        --chmod=u=rwX \
+        --delete-before \
+        --delay-updates \
+        $out_link/ \
+        $serve/
+    else
+      set +x
+      ${lib.getExe error-page} "$stderr" > $error_page_absolute
+      set -x
+
+      ${lib.getExe findutils} $serve \
+        -type f \
+        ! -name $error_page_relative \
+        -delete
+    fi
+  '';
+
+  # https://watchexec.github.io/
+  watcher = writeShellScriptBin "watcher" ''
+    set -euxo pipefail
+
+    ${lib.getExe watchexec} \
+      --shell=none \
+      --restart \
+      --print-events \
+      ${lib.getExe build-and-copy}
+  '';
+
+  # A Rust alternative to live-server exists, but it fails to open the temporary directory.
+  # `--no-css-inject`: without this it seems that only CSS is auto-reloaded.
+  # https://www.npmjs.com/package/live-server
+  server = writeShellScriptBin "server" ''
+    set -euxo pipefail
+
+    ${lib.getExe' live-server "live-server"} \
+      --host=127.0.0.1 \
+      --verbose \
+      --no-css-inject \
+      --entry-file=$error_page_relative \
+      --open=${open} \
+      $serve
+  '';
+in
+writeShellScriptBin "devmode" ''
+  set -euxo pipefail
+
+  function handle_exit {
+    rm -rf "$tmpdir"
+  }
+
+  tmpdir=$(mktemp -d)
+  trap handle_exit EXIT
+
+  export out_link="$tmpdir/result"
+  export serve="$tmpdir/serve"
+  mkdir $serve
+  export error_page_relative=error.html
+  export error_page_absolute=$serve/$error_page_relative
+  ${lib.getExe error-page} "building …" > $error_page_absolute
+
+  ${lib.getExe parallel} \
+    --will-cite \
+    --line-buffer \
+    --tagstr '{/}' \
+    ::: \
+    "${lib.getExe watcher}" \
+    "${lib.getExe server}"
+''
diff --git a/pkgs/tools/nix/web-devmode.nix b/pkgs/tools/nix/web-devmode.nix
deleted file mode 100644
index c3cf994df65e..000000000000
--- a/pkgs/tools/nix/web-devmode.nix
+++ /dev/null
@@ -1,122 +0,0 @@
-{
-  lib,
-  findutils,
-  nodejs_latest,
-  parallel,
-  rsync,
-  watchexec,
-  writeShellScriptBin,
-  # arguments to `nix-build`, e.g. `"foo.nix -A bar"`
-  buildArgs ? "",
-  # what path to open a browser at
-  open ? "/index.html",
-}:
-let
-  inherit (nodejs_latest.pkgs) live-server;
-
-  error-page = writeShellScriptBin "error-page" ''
-    cat << EOF
-    <!DOCTYPE html>
-    <html>
-    <head>
-      <style>
-        @media (prefers-color-scheme: dark) {
-          :root { filter: invert(100%); }
-        }
-      </style>
-    </head>
-    <body><pre>$1</pre></body>
-    </html>
-    EOF
-  '';
-
-  # The following would have been simpler:
-  # 1. serve from `$serve`
-  # 2. pass each build a `--out-link $serve/result`
-  # But that way live-server does not seem to detect changes and therefore no
-  # auto-reloads occur.
-  # Instead, we copy the contents of each build to the `$serve` directory.
-  # Using rsync here, instead of `cp`, to get as close to an atomic
-  # directory copy operation as possible. `--delay-updates` should
-  # also go towards that.
-  build-and-copy = writeShellScriptBin "build-and-copy" ''
-    set -euxo pipefail
-
-    set +e
-    stderr=$(2>&1 nix-build --out-link $out_link ${buildArgs})
-    exit_status=$?
-    set -e
-
-    if [ $exit_status -eq 0 ];
-    then
-      # setting permissions to be able to clean up
-      ${lib.getExe rsync} \
-        --recursive \
-        --chmod=u=rwX \
-        --delete-before \
-        --delay-updates \
-        $out_link/ \
-        $serve/
-    else
-      set +x
-      ${lib.getExe error-page} "$stderr" > $error_page_absolute
-      set -x
-
-      ${lib.getExe findutils} $serve \
-        -type f \
-        ! -name $error_page_relative \
-        -delete
-    fi
-  '';
-
-  # https://watchexec.github.io/
-  watcher = writeShellScriptBin "watcher" ''
-    set -euxo pipefail
-
-    ${lib.getExe watchexec} \
-      --shell=none \
-      --restart \
-      --print-events \
-      ${lib.getExe build-and-copy}
-  '';
-
-  # A Rust alternative to live-server exists, but it fails to open the temporary directory.
-  # `--no-css-inject`: without this it seems that only CSS is auto-reloaded.
-  # https://www.npmjs.com/package/live-server
-  server = writeShellScriptBin "server" ''
-    set -euxo pipefail
-
-    ${lib.getExe' live-server "live-server"} \
-      --host=127.0.0.1 \
-      --verbose \
-      --no-css-inject \
-      --entry-file=$error_page_relative \
-      --open=${open} \
-      $serve
-  '';
-in
-writeShellScriptBin "devmode" ''
-  set -euxo pipefail
-
-  function handle_exit {
-    rm -rf "$tmpdir"
-  }
-
-  tmpdir=$(mktemp -d)
-  trap handle_exit EXIT
-
-  export out_link="$tmpdir/result"
-  export serve="$tmpdir/serve"
-  mkdir $serve
-  export error_page_relative=error.html
-  export error_page_absolute=$serve/$error_page_relative
-  ${lib.getExe error-page} "building …" > $error_page_absolute
-
-  ${lib.getExe parallel} \
-    --will-cite \
-    --line-buffer \
-    --tagstr '{/}' \
-    ::: \
-    "${lib.getExe watcher}" \
-    "${lib.getExe server}"
-''
