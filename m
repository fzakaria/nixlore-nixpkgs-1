From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] web-devmode: call as package
Date: Mon, 13 May 2024 20:23:07 +0000
Message-ID: <311459.patch.849cf137253f@nixpkgs.nixlore.dev>
In-Reply-To: <311459@nixpkgs.nixlore.dev>
References: <311459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311459/commits/849cf137253f668d8544be3b0cb4e606be20134f
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/shell.nix                  | 19 +++-----
 nixos/doc/manual/shell.nix     | 19 +++-----
 pkgs/tools/nix/web-devmode.nix | 79 +++++++++++++++++++---------------
 3 files changed, 56 insertions(+), 61 deletions(-)

diff --git a/doc/shell.nix b/doc/shell.nix
index d71e3f3a709a..d0d05d7ee4c4 100644
--- a/doc/shell.nix
+++ b/doc/shell.nix
@@ -1,20 +1,13 @@
 let
   pkgs = import ../. {
-    config = {};
-    overlays = [];
+    config = { };
+    overlays = [ ];
   };
 
   common = import ./common.nix;
   inherit (common) outputPath indexPath;
-
-  web-devmode = import ../pkgs/tools/nix/web-devmode.nix {
-    inherit pkgs;
-    buildArgs = "./.";
-    open = "/${outputPath}/${indexPath}";
-  };
 in
-  pkgs.mkShell {
-    packages = [
-      web-devmode
-    ];
-  }
+pkgs.callPackage ../pkgs/tools/nix/web-devmode.nix {
+  buildArgs = "./.";
+  open = "/${outputPath}/${indexPath}";
+}
diff --git a/nixos/doc/manual/shell.nix b/nixos/doc/manual/shell.nix
index 70500a12b037..7765358ddb32 100644
--- a/nixos/doc/manual/shell.nix
+++ b/nixos/doc/manual/shell.nix
@@ -1,20 +1,13 @@
 let
   pkgs = import ../../.. {
-    config = {};
-    overlays = [];
+    config = { };
+    overlays = [ ];
   };
 
   common = import ./common.nix;
   inherit (common) outputPath indexPath;
-
-  web-devmode = import ../../../pkgs/tools/nix/web-devmode.nix {
-    inherit pkgs;
-    buildArgs = "../../release.nix -A manualHTML.${builtins.currentSystem}";
-    open = "/${outputPath}/${indexPath}";
-  };
 in
-  pkgs.mkShell {
-    packages = [
-      web-devmode
-    ];
-  }
+pkgs.callPackage ../../../pkgs/tools/nix/web-devmode.nix {
+  buildArgs = "../../release.nix -A manualHTML.${builtins.currentSystem}";
+  open = "/${outputPath}/${indexPath}";
+}
diff --git a/pkgs/tools/nix/web-devmode.nix b/pkgs/tools/nix/web-devmode.nix
index 6ebdc31118f0..202fa23c2a27 100644
--- a/pkgs/tools/nix/web-devmode.nix
+++ b/pkgs/tools/nix/web-devmode.nix
@@ -1,13 +1,21 @@
 {
-  pkgs,
+  lib,
+  findutils,
+  mkShell,
+  nodejs_latest,
+  parallel,
+  rsync,
+  watchexec,
+  writeShellScriptBin,
   # arguments to `nix-build`, e.g. `"foo.nix -A bar"`
   buildArgs,
   # what path to open a browser at
   open,
-}: let
-  inherit (pkgs) lib;
+}:
+let
+  inherit (nodejs_latest.pkgs) live-server;
 
-  error_page = pkgs.writeShellScriptBin "error_page" ''
+  error_page = writeShellScriptBin "error_page" ''
     echo "<!DOCTYPE html>
     <html>
     <head>
@@ -30,7 +38,7 @@
   # Using rsync here, instead of `cp`, to get as close to an atomic
   # directory copy operation as possible. `--delay-updates` should
   # also go towards that.
-  build_and_copy = pkgs.writeShellScriptBin "build_and_copy" ''
+  build_and_copy = writeShellScriptBin "build_and_copy" ''
     set -euxo pipefail
 
     set +e
@@ -41,7 +49,7 @@
     if [ $exit_status -eq 0 ];
     then
       # setting permissions to be able to clean up
-      ${lib.getBin pkgs.rsync}/bin/rsync \
+      ${lib.getBin rsync}/bin/rsync \
         --recursive \
         --chmod=u=rwX \
         --delete-before \
@@ -53,7 +61,7 @@
       ${lib.getBin error_page}/bin/error_page "$stderr" > $error_page_absolute
       set -x
 
-      ${lib.getBin pkgs.findutils}/bin/find $serve \
+      ${lib.getBin findutils}/bin/find $serve \
         -type f \
         ! -name $error_page_relative \
         -delete
@@ -61,10 +69,10 @@
   '';
 
   # https://watchexec.github.io/
-  watcher = pkgs.writeShellScriptBin "watcher" ''
+  watcher = writeShellScriptBin "watcher" ''
     set -euxo pipefail
 
-    ${lib.getBin pkgs.watchexec}/bin/watchexec \
+    ${lib.getBin watchexec}/bin/watchexec \
       --shell=none \
       --restart \
       --print-events \
@@ -74,10 +82,10 @@
   # A Rust alternative to live-server exists, but it was not in nixpkgs.
   # `--no-css-inject`: without this it seems that only CSS is auto-reloaded.
   # https://www.npmjs.com/package/live-server
-  server = pkgs.writeShellScriptBin "server" ''
+  server = writeShellScriptBin "server" ''
     set -euxo pipefail
 
-    ${lib.getBin pkgs.nodePackages_latest.live-server}/bin/live-server \
+    ${lib.getBin live-server}/bin/live-server \
       --host=127.0.0.1 \
       --verbose \
       --no-css-inject \
@@ -86,32 +94,33 @@
       $serve
   '';
 
-  devmode =
-    pkgs.writeShellScriptBin "devmode"
-    ''
-      set -euxo pipefail
+  devmode = writeShellScriptBin "devmode" ''
+    set -euxo pipefail
 
-      function handle_exit {
-        rm -rf "$tmpdir"
-      }
+    function handle_exit {
+      rm -rf "$tmpdir"
+    }
 
-      tmpdir=$(mktemp -d)
-      trap handle_exit EXIT
+    tmpdir=$(mktemp -d)
+    trap handle_exit EXIT
 
-      export out_link="$tmpdir/result"
-      export serve="$tmpdir/serve"
-      mkdir $serve
-      export error_page_relative=error.html
-      export error_page_absolute=$serve/$error_page_relative
-      ${lib.getBin error_page}/bin/error_page "building …" > $error_page_absolute
+    export out_link="$tmpdir/result"
+    export serve="$tmpdir/serve"
+    mkdir $serve
+    export error_page_relative=error.html
+    export error_page_absolute=$serve/$error_page_relative
+    ${lib.getBin error_page}/bin/error_page "building …" > $error_page_absolute
 
-      ${lib.getBin pkgs.parallel}/bin/parallel \
-        --will-cite \
-        --line-buffer \
-        --tagstr '{/}' \
-        ::: \
-        "${lib.getBin watcher}/bin/watcher" \
-        "${lib.getBin server}/bin/server"
-    '';
+    ${lib.getBin parallel}/bin/parallel \
+      --will-cite \
+      --line-buffer \
+      --tagstr '{/}' \
+      ::: \
+      "${lib.getBin watcher}/bin/watcher" \
+      "${lib.getBin server}/bin/server"
+  '';
 in
-  devmode
+mkShell {
+  name = "web-devmode";
+  packages = [ devmode ];
+}
