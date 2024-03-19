From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] electrum: allow update.nix to update git hash for tests
Date: Tue, 19 Mar 2024 14:50:51 +0000
Message-ID: <297199.patch.2ec1d154f566@nixpkgs.nixlore.dev>
In-Reply-To: <297199@nixpkgs.nixlore.dev>
References: <297199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297199/commits/2ec1d154f566d79c0c972fb4d3e73a8cea7892ba
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 12 +++------
 pkgs/applications/misc/electrum/update.nix  | 27 ++++++++++++++++++---
 2 files changed, 27 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index eb24885ca142..f0235758e2bc 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -42,16 +42,12 @@ let
     else "libzbar${stdenv.hostPlatform.extensions.sharedLibrary}";
 
   # Not provided in official source releases, which are what upstream signs.
+  githash = "sha256-baMCeJlsC1C9S2lSolKk3oOFTGNRffTUO3yLluXrp+c=";
   tests = fetchFromGitHub {
     owner = "spesmilo";
     repo = "electrum";
     rev = version;
-    sha256 = "sha256-fDu2PlEQOF7ftlS6dYw15S2XiAx+D/bng4zC9ELj6uk=";
-
-    postFetch = ''
-      mv $out ./all
-      mv ./all/tests $out
-    '';
+    hash = githash;
   };
 
 in
@@ -62,12 +58,12 @@ python.pkgs.buildPythonApplication {
 
   src = fetchurl {
     url = "https://download.electrum.org/${version}/Electrum-${version}.tar.gz";
-    sha256 = "sha256-lDuwXhOjcbCx8x/oIoigrklDwCbhn1trf5lDf/X/1Qc=";
+    hash = "sha256-lDuwXhOjcbCx8x/oIoigrklDwCbhn1trf5lDf/X/1Qc=";
   };
 
   postUnpack = ''
     # can't symlink, tests get confused
-    cp -ar ${tests} $sourceRoot/tests
+    cp -ar "${tests}/tests" $sourceRoot/tests
   '';
 
   nativeBuildInputs = lib.optionals enableQt [ wrapQtAppsHook ];
diff --git a/pkgs/applications/misc/electrum/update.nix b/pkgs/applications/misc/electrum/update.nix
index 123e5ff60160..9a4e047da092 100644
--- a/pkgs/applications/misc/electrum/update.nix
+++ b/pkgs/applications/misc/electrum/update.nix
@@ -9,6 +9,7 @@
 , gnupg
 , gnused
 , nix
+, nix-prefetch
 }:
 
 let
@@ -45,11 +46,14 @@ export PATH=${lib.makeBinPath [
   gnupg
   gnused
   nix
+  nix-prefetch
 ]}
 
-tmpdir="$(mktemp -d)"
-trap 'rm -rf -- "$tmpdir"' EXIT
-pushd "$tmpdir"
+# Create a temp directory for our downloads
+tmpdir=$(mktemp -d --tmpdir electrum-update-XXXX) \
+  || (echo "Failed to create temp directory" && exit 1)
+pushd "$tmpdir" || exit 1
+trap 'rm -r -- "$tmpdir"' EXIT
 
 version=$(curl -L --list-only -- '${downloadPageUrl}' \
     | grep -Po '<a href="\K([[:digit:]]+\.?)+' \
@@ -72,7 +76,22 @@ gpg --batch --import ${gpgImportPaths}
 gpg --batch --verify "$sigFile" "$srcFile"
 
 sha256=$(nix-prefetch-url --type sha256 "file://$PWD/$srcFile")
+hash=$(nix hash to-sri sha256:$sha256)
 
+# Return to previous directory
 popd
-update-source-version electrum "$version" "$sha256"
+update-source-version electrum "$version" "$hash"
+
+# Update githash variable for downloading tests
+githash=$(nix-prefetch fetchFromGitHub --owner "spesmilo" --repo "electrum" --rev "$version")
+# Find location of default.nix file
+defaultdotnix=$(nix-instantiate --eval --strict -A "electrum.meta.position" | sed -re 's/^"(.*):[0-9]+"$/\1/')
+
+if [[ -e "$defaultdotnix" ]]; then
+  oldgithash=$(sed -n 's/^.*githash\s*=\s*"\(.*\)";.*$/\1/p' default.nix)
+  # If githash has changed replace it with new hash
+  if [ "$oldgithash" != "$githash" ]; then
+    sed -i "s/githash = \".*\";/githash = \"$githash\";/" $defaultdotnix
+  fi
+fi
 ''
