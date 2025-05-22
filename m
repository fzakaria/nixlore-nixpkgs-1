From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] devmode: simplify build-and-copy
Date: Thu, 22 May 2025 13:19:41 +0000
Message-ID: <409766.patch.952c4d1cbcc6@nixpkgs.nixlore.dev>
In-Reply-To: <409766@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766/commits/952c4d1cbcc63fa8841bd229f604a2bb76230293
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devmode/package.nix | 51 ++++++++---------------------
 1 file changed, 14 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/de/devmode/package.nix b/pkgs/by-name/de/devmode/package.nix
index badae1f1791f..bd46a70e522f 100644
--- a/pkgs/by-name/de/devmode/package.nix
+++ b/pkgs/by-name/de/devmode/package.nix
@@ -1,9 +1,7 @@
 {
   lib,
-  findutils,
   live-server,
   parallel,
-  rsync,
   watchexec,
   writeShellScriptBin,
   # arguments to `nix-build`, e.g. `"foo.nix -A bar"`
@@ -13,7 +11,10 @@
 }:
 let
   error-page = writeShellScriptBin "error-page" ''
-    cat << EOF
+    rm -rf $serve
+    mkdir -p "$(dirname $error_page_absolute)"
+
+    cat > $error_page_absolute << EOF
     <!DOCTYPE html>
     <html>
     <head>
@@ -28,43 +29,20 @@ let
     EOF
   '';
 
-  # The following would have been simpler:
-  # 1. serve from `$serve`
-  # 2. pass each build a `--out-link $serve/result`
-  # But that way live-server does not seem to detect changes and therefore no
-  # auto-reloads occur.
-  # Instead, we copy the contents of each build to the `$serve` directory.
-  # Using rsync here, instead of `cp`, to get as close to an atomic
-  # directory copy operation as possible. `--delay-updates` should
-  # also go towards that.
   build-and-copy = writeShellScriptBin "build-and-copy" ''
     set -euxo pipefail
 
     set +e
-    stderr=$(2>&1 nix-build --out-link $out_link ${buildArgs})
+    stderr=$(2>&1 nix-build --out-link $staging ${buildArgs})
     exit_status=$?
     set -e
 
-    if [ $exit_status -eq 0 ];
-    then
-      # setting permissions to be able to clean up
-      ${lib.getExe rsync} \
-        --recursive \
-        --chmod=u=rwX \
-        --delete-before \
-        --delay-updates \
-        --links \
-        $out_link/ \
-        $serve/
-    else
-      set +x
-      ${lib.getExe error-page} "$stderr" > $error_page_absolute
-      set -x
+    rm -rf $serve
 
-      ${lib.getExe findutils} $serve \
-        -type f \
-        ! -name $error_page_relative \
-        -delete
+    if [ $exit_status -eq 0 ]; then
+      mv $staging $serve
+    else
+      ${lib.getExe error-page} "$stderr"
     fi
   '';
 
@@ -99,12 +77,11 @@ writeShellScriptBin "devmode" ''
   tmpdir=$(mktemp -d)
   trap handle_exit EXIT
 
-  export out_link="$tmpdir/result"
   export serve="$tmpdir/serve"
-  mkdir $serve
-  export error_page_relative=error.html
-  export error_page_absolute=$serve/$error_page_relative
-  ${lib.getExe error-page} "building …" > $error_page_absolute
+  export staging="$tmpdir/staging"
+  export error_page_absolute="$serve/${open}"
+
+  ${lib.getExe error-page} "building …"
 
   ${lib.getExe parallel} \
     --will-cite \
