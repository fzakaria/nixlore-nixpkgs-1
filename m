From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] doc: extract manpage-urls test into its own package
Date: Mon, 13 May 2024 20:23:12 +0000
Message-ID: <311459.patch.8bb7777aee22@nixpkgs.nixlore.dev>
In-Reply-To: <311459@nixpkgs.nixlore.dev>
References: <311459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311459/commits/8bb7777aee22d012e05a44206202b73939e1dfac
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix            | 22 +---------------------
 doc/tests/manpage-urls.nix | 31 +++++++++++++++++++++++++++++++
 2 files changed, 32 insertions(+), 21 deletions(-)
 create mode 100644 doc/tests/manpage-urls.nix

diff --git a/doc/default.nix b/doc/default.nix
index 6cbec54f7967..10c338e73b9f 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -93,26 +93,6 @@ in pkgs.stdenv.mkDerivation {
 
   passthru = {
     inherit pythonInterpreterTable;
-    tests.manpage-urls = with pkgs; testers.invalidateFetcherByDrvHash
-    ({ name ? "manual_check-manpage-urls"
-     , script
-     , urlsFile
-     }: runCommand name {
-      nativeBuildInputs = [
-        cacert
-        (python3.withPackages (p: with p; [
-          aiohttp
-          rich
-          structlog
-        ]))
-      ];
-      outputHash = "sha256-47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=";  # Empty output
-    } ''
-      python3 ${script} ${urlsFile}
-      touch $out
-    '') {
-      script = ./tests/manpage-urls.py;
-      urlsFile = ./manpage-urls.json;
-    };
+    tests.manpage-urls = callPackage ./tests/manpage-urls.nix { };
   };
 }
diff --git a/doc/tests/manpage-urls.nix b/doc/tests/manpage-urls.nix
new file mode 100644
index 000000000000..084fabdd0f3d
--- /dev/null
+++ b/doc/tests/manpage-urls.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  runCommand,
+  invalidateFetcherByDrvHash,
+  cacert,
+  python3,
+}:
+
+invalidateFetcherByDrvHash (
+  {
+    name ? "manual_check-manpage-urls",
+    script ? ./manpage-urls.py,
+    urlsFile ? ../manpage-urls.json,
+  }:
+  runCommand name
+    {
+      nativeBuildInputs = [
+        cacert
+        (python3.withPackages (p: [
+          p.aiohttp
+          p.rich
+          p.structlog
+        ]))
+      ];
+      outputHash = "sha256-47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU="; # Empty output
+    }
+    ''
+      python3 ${script} ${urlsFile}
+      touch $out
+    ''
+) { }
