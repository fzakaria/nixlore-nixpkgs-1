From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qgis: add update script
Date: Sat, 22 Feb 2025 00:21:25 +0000
Message-ID: <384085.patch.75de476cf535@nixpkgs.nixlore.dev>
In-Reply-To: <384085@nixpkgs.nixlore.dev>
References: <384085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384085/commits/75de476cf535908b3b41d70940a4a2f3abcd5002
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/qgis/default.nix |  6 +++++-
 pkgs/applications/gis/qgis/ltr.nix     |  6 +++++-
 pkgs/applications/gis/qgis/update.sh   | 20 ++++++++++++++++++++
 3 files changed, 30 insertions(+), 2 deletions(-)
 create mode 100755 pkgs/applications/gis/qgis/update.sh

diff --git a/pkgs/applications/gis/qgis/default.nix b/pkgs/applications/gis/qgis/default.nix
index 29294726714c..46b83449e02b 100644
--- a/pkgs/applications/gis/qgis/default.nix
+++ b/pkgs/applications/gis/qgis/default.nix
@@ -21,7 +21,7 @@ let
 in
 symlinkJoin rec {
 
-  inherit (qgis-unwrapped) version;
+  inherit (qgis-unwrapped) version src;
   name = "qgis-${version}";
 
   paths = [ qgis-unwrapped ];
@@ -47,6 +47,10 @@ symlinkJoin rec {
   passthru = {
     unwrapped = qgis-unwrapped;
     tests.qgis = nixosTests.qgis;
+    updateScript = [
+      ./update.sh
+      "qgis"
+    ];
   };
 
   meta = qgis-unwrapped.meta;
diff --git a/pkgs/applications/gis/qgis/ltr.nix b/pkgs/applications/gis/qgis/ltr.nix
index 9d53d47af96c..2a2c6e730875 100644
--- a/pkgs/applications/gis/qgis/ltr.nix
+++ b/pkgs/applications/gis/qgis/ltr.nix
@@ -21,7 +21,7 @@ let
 in
 symlinkJoin rec {
 
-  inherit (qgis-ltr-unwrapped) version;
+  inherit (qgis-ltr-unwrapped) version src;
   name = "qgis-${version}";
 
   paths = [ qgis-ltr-unwrapped ];
@@ -48,6 +48,10 @@ symlinkJoin rec {
   passthru = {
     unwrapped = qgis-ltr-unwrapped;
     tests.qgis-ltr = nixosTests.qgis-ltr;
+    updateScript = [
+      ./update.sh
+      "qgis-ltr"
+    ];
   };
 
   inherit (qgis-ltr-unwrapped) meta;
diff --git a/pkgs/applications/gis/qgis/update.sh b/pkgs/applications/gis/qgis/update.sh
new file mode 100755
index 000000000000..87a95697a1ca
--- /dev/null
+++ b/pkgs/applications/gis/qgis/update.sh
@@ -0,0 +1,20 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts curl jq
+
+set -eu -o pipefail
+
+url="https://version.qgis.org/version.json"
+
+package="$1"
+
+function make_version {
+    jq --raw-output '[.major, .minor, .patch] | join(".")'
+}
+
+if [ "$package" == "qgis" ]; then
+    version="$(curl --silent $url | jq '.latest' | make_version)"
+elif [ "$package" == "qgis-ltr" ]; then
+    version="$(curl --silent $url | jq '.ltr' | make_version)"
+fi
+
+update-source-version "$package" "$version"
