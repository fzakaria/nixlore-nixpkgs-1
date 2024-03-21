From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] electrum: update.nix - allow updates to githash
Date: Thu, 21 Mar 2024 11:17:07 +0000
Message-ID: <297692.patch.44b7db876f4b@nixpkgs.nixlore.dev>
In-Reply-To: <297692@nixpkgs.nixlore.dev>
References: <297692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297692/commits/44b7db876f4b518796f048606dd61b716ce2aae1
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/electrum/default.nix | 12 ++++--------
 pkgs/applications/misc/electrum/update.nix  | 18 +++++++++++++++++-
 2 files changed, 21 insertions(+), 9 deletions(-)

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
index 85004c087d11..353781d177ae 100644
--- a/pkgs/applications/misc/electrum/update.nix
+++ b/pkgs/applications/misc/electrum/update.nix
@@ -9,6 +9,7 @@
 , gnupg
 , gnused
 , nix
+, nix-prefetch
 }:
 
 let
@@ -45,6 +46,7 @@ export PATH=${lib.makeBinPath [
   gnupg
   gnused
   nix
+  nix-prefetch
 ]}
 
 # Download files to a temp directory
@@ -73,7 +75,21 @@ gpg --batch --import ${gpgImportPaths}
 gpg --batch --verify "$sigFile" "$srcFile"
 
 sha256=$(nix-prefetch-url --type sha256 "file://$PWD/$srcFile")
+hash=$(nix hash to-sri sha256:$sha256)
 
 popd
-update-source-version electrum "$version" "$sha256"
+update-source-version electrum "$version" "$hash"
+
+# Check if githash needs updating
+githash=$(nix-prefetch fetchFromGitHub --owner "spesmilo" --repo "electrum" --rev "$version")
+# Find location of default.nix
+defaultdotnix=$(nix-instantiate --eval --strict -A "electrum.meta.position" | sed -re 's/^"(.*):[0-9]+"$/\1/')
+if [[ -e "$defaultdotnix" ]]; then
+  oldgithash="$(sed -n 's/.*githash *= *"\(.*\)";/\1/p' $defaultdotnix)"
+  # If changed replace with new hash
+  if [ "$oldgithash" != "$githash" ]; then
+    sed -i "s/githash = \".*\";/githash = \"$githash\";/" $defaultdotnix
+  fi
+fi
+
 ''
