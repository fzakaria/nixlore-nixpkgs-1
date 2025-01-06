From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] isa-l: move to by-name
Date: Mon, 06 Jan 2025 16:21:47 +0000
Message-ID: <371486.patch.d9d1e233da51@nixpkgs.nixlore.dev>
In-Reply-To: <371486@nixpkgs.nixlore.dev>
References: <371486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371486/commits/d9d1e233da515db87f9afae8785cbdc227629f2c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/is/isa-l/package.nix            | 81 ++++++++++++++++++++
 pkgs/development/libraries/isa-l/default.nix | 81 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 81 insertions(+), 83 deletions(-)
 create mode 100644 pkgs/by-name/is/isa-l/package.nix
 delete mode 100644 pkgs/development/libraries/isa-l/default.nix

diff --git a/pkgs/by-name/is/isa-l/package.nix b/pkgs/by-name/is/isa-l/package.nix
new file mode 100644
index 000000000000..ea4a682f05f6
--- /dev/null
+++ b/pkgs/by-name/is/isa-l/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  runCommand,
+  autoreconfHook,
+  nix,
+  nasm,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "isa-l";
+  version = "2.31.0-unstable-2024-04-25";
+
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "isa-l";
+    rev = "dbaf284e112bea1b90983772a3164e794b923aaf";
+    sha256 = "sha256-eM1K3uObb4eZq0nSfafltp5DuZIDwknUYj9CdLn14lY=";
+  };
+
+  nativeBuildInputs = [
+    nasm
+    autoreconfHook
+  ];
+
+  preConfigure = ''
+    export AS=nasm
+  '';
+
+  passthru = {
+    tests = {
+      igzip =
+        runCommand "test-isa-l-igzip"
+          {
+            nativeBuildInputs = [
+              finalAttrs.finalPackage
+            ];
+            sample =
+              runCommand "nixpkgs-lib.nar"
+                {
+                  nativeBuildInputs = [ nix ];
+                }
+                ''
+                  nix nar --extra-experimental-features nix-command pack ${../../../../lib} > "$out"
+                '';
+            meta = {
+              description = "Cross validation of igzip provided by isa-l with gzip";
+            };
+          }
+          ''
+            HASH_ORIGINAL="$(cat "$sample" | sha256sum | cut -d" " -f1)"
+            HASH_COMPRESSION_TEST="$(igzip -c "$sample" | gzip -d -c | sha256sum | cut -d" " -f1)"
+            HASH_DECOMPRESSION_TEST="$(gzip -c "$sample" | igzip -d -c | sha256sum | cut -d" " -f1)"
+            if [[ "$HASH_COMPRESSION_TEST" != "$HASH_ORIGINAL" ]] || [[ "$HASH_DECOMPRESSION_TEST" != "$HASH_ORIGINAL" ]]; then
+              if [[ "HASH_COMPRESSION_TEST" != "$HASH_ORIGINAL" ]]; then
+                echo "The igzip-compressed file does not decompress to the original file." 1>&2
+              fi
+              if [[ "HASH_DECOMPRESSION_TEST" != "$HASH_ORIGINAL" ]]; then
+                echo "igzip does not decompress the gzip-compressed archive to the original file." 1>&2
+              fi
+              echo "SHA256 checksums:" 1>&2
+              printf '  original file:\t%s\n' "$HASH_ORIGINAL" 1>&2
+              printf '  compression test:\t%s\n' "$HASH_COMPRESSION_TEST" 1>&2
+              printf '  decompression test:\t%s\n' "$HASH_DECOMPRESSION_TEST" 1>&2
+              exit 1
+            fi
+            touch "$out"
+          '';
+    };
+  };
+
+  meta = {
+    description = "Collection of optimised low-level functions targeting storage applications";
+    mainProgram = "igzip";
+    license = lib.licenses.bsd3;
+    homepage = "https://github.com/intel/isa-l";
+    maintainers = with lib.maintainers; [ jbedo ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/development/libraries/isa-l/default.nix b/pkgs/development/libraries/isa-l/default.nix
deleted file mode 100644
index ea4a682f05f6..000000000000
--- a/pkgs/development/libraries/isa-l/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  runCommand,
-  autoreconfHook,
-  nix,
-  nasm,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "isa-l";
-  version = "2.31.0-unstable-2024-04-25";
-
-  src = fetchFromGitHub {
-    owner = "intel";
-    repo = "isa-l";
-    rev = "dbaf284e112bea1b90983772a3164e794b923aaf";
-    sha256 = "sha256-eM1K3uObb4eZq0nSfafltp5DuZIDwknUYj9CdLn14lY=";
-  };
-
-  nativeBuildInputs = [
-    nasm
-    autoreconfHook
-  ];
-
-  preConfigure = ''
-    export AS=nasm
-  '';
-
-  passthru = {
-    tests = {
-      igzip =
-        runCommand "test-isa-l-igzip"
-          {
-            nativeBuildInputs = [
-              finalAttrs.finalPackage
-            ];
-            sample =
-              runCommand "nixpkgs-lib.nar"
-                {
-                  nativeBuildInputs = [ nix ];
-                }
-                ''
-                  nix nar --extra-experimental-features nix-command pack ${../../../../lib} > "$out"
-                '';
-            meta = {
-              description = "Cross validation of igzip provided by isa-l with gzip";
-            };
-          }
-          ''
-            HASH_ORIGINAL="$(cat "$sample" | sha256sum | cut -d" " -f1)"
-            HASH_COMPRESSION_TEST="$(igzip -c "$sample" | gzip -d -c | sha256sum | cut -d" " -f1)"
-            HASH_DECOMPRESSION_TEST="$(gzip -c "$sample" | igzip -d -c | sha256sum | cut -d" " -f1)"
-            if [[ "$HASH_COMPRESSION_TEST" != "$HASH_ORIGINAL" ]] || [[ "$HASH_DECOMPRESSION_TEST" != "$HASH_ORIGINAL" ]]; then
-              if [[ "HASH_COMPRESSION_TEST" != "$HASH_ORIGINAL" ]]; then
-                echo "The igzip-compressed file does not decompress to the original file." 1>&2
-              fi
-              if [[ "HASH_DECOMPRESSION_TEST" != "$HASH_ORIGINAL" ]]; then
-                echo "igzip does not decompress the gzip-compressed archive to the original file." 1>&2
-              fi
-              echo "SHA256 checksums:" 1>&2
-              printf '  original file:\t%s\n' "$HASH_ORIGINAL" 1>&2
-              printf '  compression test:\t%s\n' "$HASH_COMPRESSION_TEST" 1>&2
-              printf '  decompression test:\t%s\n' "$HASH_DECOMPRESSION_TEST" 1>&2
-              exit 1
-            fi
-            touch "$out"
-          '';
-    };
-  };
-
-  meta = {
-    description = "Collection of optimised low-level functions targeting storage applications";
-    mainProgram = "igzip";
-    license = lib.licenses.bsd3;
-    homepage = "https://github.com/intel/isa-l";
-    maintainers = with lib.maintainers; [ jbedo ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd1a3db79f56..83f47ba2fc8f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8679,8 +8679,6 @@ with pkgs;
 
   hci = callPackage ../development/tools/continuous-integration/hci { };
 
-  isa-l = callPackage ../development/libraries/isa-l { };
-
   niv = lib.getBin (haskell.lib.compose.justStaticExecutables haskellPackages.niv);
 
   ormolu = lib.getBin (haskell.lib.compose.justStaticExecutables haskellPackages.ormolu);
