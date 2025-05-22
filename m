From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] devmode: swap nodejsPackages_latest.live-server for live-server
Date: Thu, 22 May 2025 13:19:40 +0000
Message-ID: <409766.patch.24115a7c011c@nixpkgs.nixlore.dev>
In-Reply-To: <409766@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766/commits/24115a7c011c719d4903ae0cf2e4642fd9690598
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devmode/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/de/devmode/package.nix b/pkgs/by-name/de/devmode/package.nix
index 011127b26ea1..badae1f1791f 100644
--- a/pkgs/by-name/de/devmode/package.nix
+++ b/pkgs/by-name/de/devmode/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   findutils,
-  nodejs_latest,
+  live-server,
   parallel,
   rsync,
   watchexec,
@@ -12,8 +12,6 @@
   open ? "/index.html",
 }:
 let
-  inherit (nodejs_latest.pkgs) live-server;
-
   error-page = writeShellScriptBin "error-page" ''
     cat << EOF
     <!DOCTYPE html>
@@ -81,17 +79,12 @@ let
       ${lib.getExe build-and-copy}
   '';
 
-  # A Rust alternative to live-server exists, but it fails to open the temporary directory.
-  # `--no-css-inject`: without this it seems that only CSS is auto-reloaded.
-  # https://www.npmjs.com/package/live-server
+  # https://crates.io/crates/live-server
   server = writeShellScriptBin "server" ''
     set -euxo pipefail
 
-    ${lib.getExe' live-server "live-server"} \
+    ${lib.getExe live-server} \
       --host=127.0.0.1 \
-      --verbose \
-      --no-css-inject \
-      --entry-file=$error_page_relative \
       --open=${open} \
       $serve
   '';
