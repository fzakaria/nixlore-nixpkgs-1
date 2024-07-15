From: "Smaug123" <3138005+Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet: write content hash in fetchNuget
Date: Mon, 15 Jul 2024 21:00:38 +0000
Message-ID: <327475.patch.b4ebeb6dd6a0@nixpkgs.nixlore.dev>
In-Reply-To: <327475@nixpkgs.nixlore.dev>
References: <327475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327475/commits/b4ebeb6dd6a0cf84276bfa4b1a73f80a84c49859
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/make-nuget-deps/default.nix        |  3 ++-
 .../dotnet/nuget-to-nix/default.nix           |  2 ++
 .../dotnet/nuget-to-nix/nuget-to-nix.sh       | 19 ++++++++++++++++---
 3 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
index a89771eea112..d0e4cd8b5044 100644
--- a/pkgs/build-support/dotnet/make-nuget-deps/default.nix
+++ b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
@@ -2,7 +2,8 @@
 { name, nugetDeps ? import sourceFile, sourceFile ? null }:
 linkFarmFromDrvs "${name}-nuget-deps" (nugetDeps {
   fetchNuGet = { pname, version, sha256 ? "", hash ? ""
-    , url ? "https://www.nuget.org/api/v2/package/${pname}/${version}" }:
+    , url ? "https://www.nuget.org/api/v2/package/${pname}/${version}"
+    , ... }:
     let
       src = fetchurl {
         name = "${pname}.${version}.nupkg";
diff --git a/pkgs/build-support/dotnet/nuget-to-nix/default.nix b/pkgs/build-support/dotnet/nuget-to-nix/default.nix
index 3fdda4ac68d3..e436030177b5 100644
--- a/pkgs/build-support/dotnet/nuget-to-nix/default.nix
+++ b/pkgs/build-support/dotnet/nuget-to-nix/default.nix
@@ -9,6 +9,7 @@
 , curl
 , gnugrep
 , gawk
+, zip
 , dotnet-sdk
 }:
 
@@ -26,6 +27,7 @@ runCommandLocal "nuget-to-nix" {
       gnugrep
       gawk
       dotnet-sdk
+      zip
     ];
   };
 
diff --git a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
index 92b0200ec034..ec9dbac2f378 100755
--- a/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
+++ b/pkgs/build-support/dotnet/nuget-to-nix/nuget-to-nix.sh
@@ -1,4 +1,5 @@
 #!@runtimeShell@
+# shellcheck shell=bash
 
 set -euo pipefail
 shopt -s nullglob
@@ -31,7 +32,7 @@ for index in "${sources[@]}"; do
         continue
     fi
 
-    remote_sources+=($index)
+    remote_sources+=("$index")
 
     base_address=$(
     curl --compressed --netrc -fsL "$index" | \
@@ -91,10 +92,22 @@ for package in *; do
       exit 1
     fi
 
+    source_independent_hash=""
+    nupkg_file=$(echo "$version/$package.$version.nupkg" | tr '[:upper:]' '[:lower:]')
+    stripped_file=$(mktemp tmp-XXXXXXXX.zip)
+    if zip --quiet "$nupkg_file" --output-file "$stripped_file" --temp-path "$TMPDIR" --delete .signature.p7s ; then
+        source_independent_hash=$(nix-hash --type sha256 --sri "$stripped_file")
+        rm "$stripped_file"
+    else
+        rm "$stripped_file"
+        (( $? == 12 ))
+        source_independent_hash=$(nix-hash --type sha256 --sri "$nupkg_file")
+    fi
+
     if [[ "$source" != https://api.nuget.org/v3/index.json ]]; then
-      echo "  (fetchNuGet { pname = \"$id\"; version = \"$version\"; hash = \"$hash\"; url = \"$url\"; })"
+      echo "  (fetchNuGet { pname = \"$id\"; version = \"$version\"; hash = \"$hash\"; sourceIndependentHash = \"$source_independent_hash\"; url = \"$url\"; })"
     else
-      echo "  (fetchNuGet { pname = \"$id\"; version = \"$version\"; hash = \"$hash\"; })"
+      echo "  (fetchNuGet { pname = \"$id\"; version = \"$version\"; sourceIndependentHash = \"$source_independent_hash\"; hash = \"$hash\"; })"
     fi
   done
   cd ..
