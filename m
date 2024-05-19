From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gmic: transplant update script to a separated file
Date: Sun, 19 May 2024 23:37:55 +0000
Message-ID: <313008.patch.514cb320e226@nixpkgs.nixlore.dev>
In-Reply-To: <313008@nixpkgs.nixlore.dev>
References: <313008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313008/commits/514cb320e226053ac1747dc40f25f776a7bf891f
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmic/package.nix      | 59 ++++++++++-----------------
 pkgs/by-name/gm/gmic/update-script.sh | 22 ++++++++++
 2 files changed, 43 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/gm/gmic/update-script.sh

diff --git a/pkgs/by-name/gm/gmic/package.nix b/pkgs/by-name/gm/gmic/package.nix
index 5bccd2b65225..ed9c6ade4477 100644
--- a/pkgs/by-name/gm/gmic/package.nix
+++ b/pkgs/by-name/gm/gmic/package.nix
@@ -1,13 +1,12 @@
 {
   lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchurl,
   cimg,
   cmake,
   common-updater-scripts,
   coreutils,
   curl,
+  fetchFromGitHub,
+  fetchurl,
   fftw,
   gmic-qt,
   gnugrep,
@@ -21,7 +20,9 @@
   opencv,
   openexr,
   pkg-config,
-  writeShellScript,
+  runtimeShell,
+  stdenv,
+  substituteAll,
   zlib,
 }:
 
@@ -93,37 +94,19 @@ stdenv.mkDerivation (finalAttrs: {
       inherit cimg gmic-qt;
     };
 
-    updateScript = writeShellScript "gmic-update-script" ''
-      set -o errexit
-      PATH=${
-        lib.makeBinPath [
-          common-updater-scripts
-          coreutils
-          curl
-          gnugrep
-          gnused
-          jq
-        ]
-      }
-
-      latestVersion=$(curl 'https://gmic.eu/files/source/' \
-                       | grep -E 'gmic_[^"]+\.tar\.gz' \
-                       | sed -E 's/.+<a href="gmic_([^"]+)\.tar\.gz".+/\1/g' \
-                       | sort --numeric-sort --reverse | head -n1)
-
-      if [[ "${finalAttrs.version}" = "$latestVersion" ]]; then
-          echo "The new version same as the old version."
-          exit 0
-      fi
-
-      for component in src gmic_stdlib; do
-          # The script will not perform an update when the version attribute is
-          # up to date from previous platform run; we need to clear it before
-          # each run
-          update-source-version "--source-key=$component" "gmic" 0 "${lib.fakeHash}"
-          update-source-version "--source-key=$component" "gmic" $latestVersion
-      done
-    '';
+    updateScript = substituteAll {
+      src = ./update-script.sh;
+      inherit runtimeShell;
+      inherit (finalAttrs) version;
+      pathTools = lib.makeBinPath [
+        common-updater-scripts
+        coreutils
+        curl
+        gnugrep
+        gnused
+        jq
+      ];
+    };
   };
 
   meta = {
@@ -131,9 +114,9 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open and full-featured framework for image processing";
     mainProgram = "gmic";
     license = lib.licenses.cecill21;
-    maintainers = [
-      lib.maintainers.AndersonTorres
-      lib.maintainers.lilyinstarlight
+    maintainers = with lib.maintainers; [
+      AndersonTorres
+      lilyinstarlight
     ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/gm/gmic/update-script.sh b/pkgs/by-name/gm/gmic/update-script.sh
new file mode 100644
index 000000000000..387759d93f88
--- /dev/null
+++ b/pkgs/by-name/gm/gmic/update-script.sh
@@ -0,0 +1,22 @@
+#!@runtimeShell@
+
+set -euo pipefail
+export PATH="@pathTools@":$PATH
+
+latestVersion=$(curl 'https://gmic.eu/files/source/' \
+                    | grep -E 'gmic_[^"]+\.tar\.gz' \
+                    | sed -E 's/.+<a href="gmic_([^"]+)\.tar\.gz".+/\1/g' \
+                    | sort --numeric-sort --reverse | head -n1)
+
+if [[ "@version@" = "$latestVersion" ]]; then
+    echo "The current version is the most recent."
+    exit 0
+fi
+
+for component in src gmic_stdlib; do
+    # The script will not perform an update when the version attribute is up to
+    # date from previous platform run; we need to clear it before each run
+    update-source-version "--source-key=$component" "gmic" 0 "${lib.fakeHash}"
+    update-source-version "--source-key=$component" "gmic" $latestVersion
+done
+
