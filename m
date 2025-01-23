From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] dotnet/update.sh: format output with nixfmt
Date: Thu, 23 Jan 2025 11:40:22 +0000
Message-ID: <376083.patch.70096406ac55@nixpkgs.nixlore.dev>
In-Reply-To: <376083@nixpkgs.nixlore.dev>
References: <376083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376083/commits/70096406ac5598e5eb89cf9213006f61a23e5cdb
X-GitHub-Login: ascyii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/dotnet/update.sh | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/dotnet/update.sh b/pkgs/development/compilers/dotnet/update.sh
index ce28f952cb75..415efcd13598 100755
--- a/pkgs/development/compilers/dotnet/update.sh
+++ b/pkgs/development/compilers/dotnet/update.sh
@@ -1,5 +1,5 @@
 #!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p curl jq nix gnused
+#!nix-shell -I nixpkgs=./. -i bash -p curl jq nix gnused nixfmt-rfc-style
 # shellcheck shell=bash
 
 set -Eeuo pipefail
@@ -310,7 +310,7 @@ update() {
     aspnetcore_sources="$(platform_sources "$aspnetcore_files")"
     runtime_sources="$(platform_sources "$runtime_files")"
 
-    result=$(mktemp)
+    result=$(mktemp -t dotnet-XXXXXX.nix)
     trap "rm -f $result" TERM INT EXIT
 
     (
@@ -388,9 +388,10 @@ in rec {
         echo "
   sdk_$major_minor_underscore = $latest_sdk;
 }"
-        )> "${result}"
+        )> "$result"
 
-        cp "${result}" "$output"
+    nixfmt "$result"
+    cp "$result" "$output"
     echo "Generated $output"
 }
 
