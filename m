From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] devmode: migrate into pkgs/by-name
Date: Fri, 03 Nov 2023 16:18:15 +0000
Message-ID: <265259.patch.388062149deb@nixpkgs.nixlore.dev>
In-Reply-To: <265259@nixpkgs.nixlore.dev>
References: <265259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265259/commits/388062149debdebb6a514eaf18d9a60678e5fbd8
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This move will also make the tool available outside of nixpkgs codebase.
---
 doc/shell.nix                       |   3 +-
 nixos/doc/manual/shell.nix          |   3 +-
 pkgs/by-name/de/devmode/package.nix | 128 ++++++++++++++++++++++++++++
 pkgs/tools/nix/web-devmode.nix      | 117 -------------------------
 4 files changed, 130 insertions(+), 121 deletions(-)
 create mode 100644 pkgs/by-name/de/devmode/package.nix
 delete mode 100644 pkgs/tools/nix/web-devmode.nix

diff --git a/doc/shell.nix b/doc/shell.nix
index d71e3f3a709a..39494fad960c 100644
--- a/doc/shell.nix
+++ b/doc/shell.nix
@@ -7,8 +7,7 @@ let
   common = import ./common.nix;
   inherit (common) outputPath indexPath;
 
-  web-devmode = import ../pkgs/tools/nix/web-devmode.nix {
-    inherit pkgs;
+  web-devmode = pkgs.devmode.override {
     buildArgs = "./.";
     open = "/${outputPath}/${indexPath}";
   };
diff --git a/nixos/doc/manual/shell.nix b/nixos/doc/manual/shell.nix
index 70500a12b037..c1e1c5dc0bc6 100644
--- a/nixos/doc/manual/shell.nix
+++ b/nixos/doc/manual/shell.nix
@@ -7,8 +7,7 @@ let
   common = import ./common.nix;
   inherit (common) outputPath indexPath;
 
-  web-devmode = import ../../../pkgs/tools/nix/web-devmode.nix {
-    inherit pkgs;
+  web-devmode = pkgs.devmode.override {
     buildArgs = "../../release.nix -A manualHTML.${builtins.currentSystem}";
     open = "/${outputPath}/${indexPath}";
   };
diff --git a/pkgs/by-name/de/devmode/package.nix b/pkgs/by-name/de/devmode/package.nix
new file mode 100644
index 000000000000..3e76074d45aa
--- /dev/null
+++ b/pkgs/by-name/de/devmode/package.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  findutils,
+  nodePackages_latest,
+  parallel,
+  rsync,
+  watchexec,
+  writeShellScriptBin,
+  # arguments to `nix-build`, e.g. `"foo.nix -A bar"`
+  buildArgs ? "./.",
+  # what path to open a browser at
+  open ? "/index.html",
+}: let
+  error_page = writeShellScriptBin "error_page" ''
+    echo "<!DOCTYPE html>
+    <html>
+    <head>
+      <style>
+        @media (prefers-color-scheme: dark) {
+          :root { filter: invert(100%); }
+        }
+      </style>
+    </head>
+    <body><pre>$1</pre></body>
+    </html>"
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
+  build_and_copy = writeShellScriptBin "build_and_copy" ''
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
+      ${lib.getBin rsync}/bin/rsync \
+        --recursive \
+        --chmod=u=rwX \
+        --delete-before \
+        --delay-updates \
+        $out_link/ \
+        $serve/
+    else
+      set +x
+      ${lib.getBin error_page}/bin/error_page "$stderr" > $error_page_absolute
+      set -x
+
+      ${lib.getBin findutils}/bin/find $serve \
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
+    ${lib.getBin watchexec}/bin/watchexec \
+      --shell=none \
+      --restart \
+      --print-events \
+      ${lib.getBin build_and_copy}/bin/build_and_copy
+  '';
+
+  # A Rust alternative to live-server exists, but it was not in nixpkgs.
+  # `--no-css-inject`: without this it seems that only CSS is auto-reloaded.
+  # https://www.npmjs.com/package/live-server
+  server = writeShellScriptBin "server" ''
+    set -euxo pipefail
+
+    ${lib.getBin nodePackages_latest.live-server}/bin/live-server \
+      --host=127.0.0.1 \
+      --verbose \
+      --no-css-inject \
+      --entry-file=$error_page_relative \
+      --open=${open} \
+      $serve
+  '';
+
+  devmode =
+    writeShellScriptBin "devmode"
+    ''
+      set -euxo pipefail
+
+      function handle_exit {
+        rm -rf "$tmpdir"
+      }
+
+      tmpdir=$(mktemp -d)
+      trap handle_exit EXIT
+
+      export out_link="$tmpdir/result"
+      export serve="$tmpdir/serve"
+      mkdir $serve
+      export error_page_relative=error.html
+      export error_page_absolute=$serve/$error_page_relative
+      ${lib.getBin error_page}/bin/error_page "building …" > $error_page_absolute
+
+      ${lib.getBin parallel}/bin/parallel \
+        --will-cite \
+        --line-buffer \
+        --tagstr '{/}' \
+        ::: \
+        "${lib.getBin watcher}/bin/watcher" \
+        "${lib.getBin server}/bin/server"
+    '';
+in
+  devmode //
+  { meta = {
+      description = "Utility program used for the development of NixOS and nixpkgs manual";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ alejandrosame mightyiam ];
+      platforms = lib.platforms.all;
+    };
+  }
diff --git a/pkgs/tools/nix/web-devmode.nix b/pkgs/tools/nix/web-devmode.nix
deleted file mode 100644
index 6ebdc31118f0..000000000000
--- a/pkgs/tools/nix/web-devmode.nix
+++ /dev/null
@@ -1,117 +0,0 @@
-{
-  pkgs,
-  # arguments to `nix-build`, e.g. `"foo.nix -A bar"`
-  buildArgs,
-  # what path to open a browser at
-  open,
-}: let
-  inherit (pkgs) lib;
-
-  error_page = pkgs.writeShellScriptBin "error_page" ''
-    echo "<!DOCTYPE html>
-    <html>
-    <head>
-      <style>
-        @media (prefers-color-scheme: dark) {
-          :root { filter: invert(100%); }
-        }
-      </style>
-    </head>
-    <body><pre>$1</pre></body>
-    </html>"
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
-  build_and_copy = pkgs.writeShellScriptBin "build_and_copy" ''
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
-      ${lib.getBin pkgs.rsync}/bin/rsync \
-        --recursive \
-        --chmod=u=rwX \
-        --delete-before \
-        --delay-updates \
-        $out_link/ \
-        $serve/
-    else
-      set +x
-      ${lib.getBin error_page}/bin/error_page "$stderr" > $error_page_absolute
-      set -x
-
-      ${lib.getBin pkgs.findutils}/bin/find $serve \
-        -type f \
-        ! -name $error_page_relative \
-        -delete
-    fi
-  '';
-
-  # https://watchexec.github.io/
-  watcher = pkgs.writeShellScriptBin "watcher" ''
-    set -euxo pipefail
-
-    ${lib.getBin pkgs.watchexec}/bin/watchexec \
-      --shell=none \
-      --restart \
-      --print-events \
-      ${lib.getBin build_and_copy}/bin/build_and_copy
-  '';
-
-  # A Rust alternative to live-server exists, but it was not in nixpkgs.
-  # `--no-css-inject`: without this it seems that only CSS is auto-reloaded.
-  # https://www.npmjs.com/package/live-server
-  server = pkgs.writeShellScriptBin "server" ''
-    set -euxo pipefail
-
-    ${lib.getBin pkgs.nodePackages_latest.live-server}/bin/live-server \
-      --host=127.0.0.1 \
-      --verbose \
-      --no-css-inject \
-      --entry-file=$error_page_relative \
-      --open=${open} \
-      $serve
-  '';
-
-  devmode =
-    pkgs.writeShellScriptBin "devmode"
-    ''
-      set -euxo pipefail
-
-      function handle_exit {
-        rm -rf "$tmpdir"
-      }
-
-      tmpdir=$(mktemp -d)
-      trap handle_exit EXIT
-
-      export out_link="$tmpdir/result"
-      export serve="$tmpdir/serve"
-      mkdir $serve
-      export error_page_relative=error.html
-      export error_page_absolute=$serve/$error_page_relative
-      ${lib.getBin error_page}/bin/error_page "building …" > $error_page_absolute
-
-      ${lib.getBin pkgs.parallel}/bin/parallel \
-        --will-cite \
-        --line-buffer \
-        --tagstr '{/}' \
-        ::: \
-        "${lib.getBin watcher}/bin/watcher" \
-        "${lib.getBin server}/bin/server"
-    '';
-in
-  devmode
