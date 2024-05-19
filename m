From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gmic-qt: transplant update script to a separated file
Date: Sun, 19 May 2024 23:37:58 +0000
Message-ID: <313008.patch.7c358e02bd5d@nixpkgs.nixlore.dev>
In-Reply-To: <313008@nixpkgs.nixlore.dev>
References: <313008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313008/commits/7c358e02bd5ddf192734678d06ee83f68568154e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmic-qt/package.nix      | 41 +++++++++---------------
 pkgs/by-name/gm/gmic-qt/update-script.sh | 17 ++++++++++
 2 files changed, 32 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/by-name/gm/gmic-qt/update-script.sh

diff --git a/pkgs/by-name/gm/gmic-qt/package.nix b/pkgs/by-name/gm/gmic-qt/package.nix
index 9b7dbfda80a8..a4cb49dd033d 100644
--- a/pkgs/by-name/gm/gmic-qt/package.nix
+++ b/pkgs/by-name/gm/gmic-qt/package.nix
@@ -20,9 +20,11 @@
   nix-update,
   openexr,
   pkg-config,
+  runtimeShell,
   stdenv,
-  writeShellScript,
+  substituteAll,
   zlib,
+  # Configurable options
   variant ? "standalone",
 }:
 
@@ -112,31 +114,18 @@ stdenv.mkDerivation (finalAttrs: {
       inherit cimg gmic;
     };
 
-    updateScript = writeShellScript "gmic-qt-update-script" ''
-      set -euo pipefail
-
-      export PATH="${
-        lib.makeBinPath [
-          coreutils
-          curl
-          gnugrep
-          gnused
-          nix-update
-        ]
-      }:$PATH"
-
-      latestVersion=$(curl 'https://gmic.eu/files/source/' \
-                       | grep -E 'gmic_[^"]+\.tar\.gz' \
-                       | sed -E 's/.+<a href="gmic_([^"]+)\.tar\.gz".+/\1/g' \
-                       | sort --numeric-sort --reverse | head -n1)
-
-      if [[ '${finalAttrs.version}' = "$latestVersion" ]]; then
-          echo "The new version same as the old version."
-          exit 0
-      fi
-
-      nix-update --version "$latestVersion"
-    '';
+    updateScript = substituteAll {
+      src = ./update-script.sh;
+      inherit runtimeShell;
+      inherit (finalAttrs) version;
+      pathTools = lib.makeBinPath [
+        coreutils
+        curl
+        gnugrep
+        gnused
+        nix-update
+      ];
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/gm/gmic-qt/update-script.sh b/pkgs/by-name/gm/gmic-qt/update-script.sh
new file mode 100644
index 000000000000..40b2aae7c40d
--- /dev/null
+++ b/pkgs/by-name/gm/gmic-qt/update-script.sh
@@ -0,0 +1,17 @@
+#!@runtimeShell@
+
+set -euo pipefail
+
+export PATH="@pathTools@:$PATH"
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
+nix-update --version "$latestVersion"
