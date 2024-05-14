From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bqn: migrate to by-name
Date: Tue, 14 May 2024 02:57:35 +0000
Message-ID: <311543.patch.dfeff03c6f49@nixpkgs.nixlore.dev>
In-Reply-To: <311543@nixpkgs.nixlore.dev>
References: <311543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311543/commits/dfeff03c6f497b71fb4c7f6757e8bcce3c606ec5
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, alias mbqn.
---
 pkgs/by-name/bq/bqn/001-libbqn-path.patch     | 12 ++++
 pkgs/by-name/bq/bqn/package.nix               | 62 +++++++++++++++++++
 .../bqn/mlochbaum-bqn/001-libbqn-path.patch   | 12 ----
 .../bqn/mlochbaum-bqn/default.nix             | 62 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 5 files changed, 75 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/bq/bqn/001-libbqn-path.patch
 create mode 100644 pkgs/by-name/bq/bqn/package.nix
 delete mode 100644 pkgs/development/interpreters/bqn/mlochbaum-bqn/001-libbqn-path.patch
 delete mode 100644 pkgs/development/interpreters/bqn/mlochbaum-bqn/default.nix

diff --git a/pkgs/by-name/bq/bqn/001-libbqn-path.patch b/pkgs/by-name/bq/bqn/001-libbqn-path.patch
new file mode 100644
index 000000000000..b23c3de44af6
--- /dev/null
+++ b/pkgs/by-name/bq/bqn/001-libbqn-path.patch
@@ -0,0 +1,12 @@
+diff -Naur source-old/bqn.js source-new/bqn.js
+--- source-old/bqn.js	1969-12-31 21:00:01.000000000 -0300
++++ source-new/bqn.js	2021-10-03 01:28:00.268998916 -0300
+@@ -4,7 +4,7 @@
+ let path = require('path');
+ let fs = require('fs');
+ 
+-let bqn = require("./docs/bqn.js");
++let bqn = require("@libbqn@");
+ module.exports = bqn;
+ let {fmt,fmtErr,sysvals,sysargs,makebqn,makerepl}=bqn;
+ let {has,list,str,unstr,dynsys,req1str,makens}=bqn.util;
diff --git a/pkgs/by-name/bq/bqn/package.nix b/pkgs/by-name/bq/bqn/package.nix
new file mode 100644
index 000000000000..ca9a99c67e63
--- /dev/null
+++ b/pkgs/by-name/bq/bqn/package.nix
@@ -0,0 +1,62 @@
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, makeWrapper
+, nodejs
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "bqn";
+  version = "0-unstable-2024-05-13";
+
+  src = fetchFromGitHub {
+    owner = "mlochbaum";
+    repo = "BQN";
+    rev = "c971a177421d532a13c4b7515535552df19681e1";
+    hash = "sha256-Fru1IIb4IxBQxrEEBoRYStxBqYJJqd+Q+Hwyk++QA68=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  buildInputs = [ nodejs ];
+
+  patches = [
+    # Creates a @libbqn@ substitution variable, to be filled in postFixup
+    ./001-libbqn-path.patch
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/bqn
+    cp bqn.js $out/share/bqn/bqn.js
+    cp docs/bqn.js $out/share/bqn/libbqn.js
+
+    makeWrapper "${lib.getBin nodejs}/bin/node" "$out/bin/mbqn" \
+      --add-flags "$out/share/bqn/bqn.js"
+
+    ln -s $out/bin/mbqn $out/bin/bqn
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    substituteInPlace $out/share/bqn/bqn.js \
+      --subst-var-by "libbqn" "$out/share/bqn/libbqn.js"
+  '';
+
+  dontConfigure = true;
+
+  dontBuild = true;
+
+  strictDeps = true;
+
+  meta = {
+    homepage = "https://github.com/mlochbaum/BQN/";
+    description = "The original BQN implementation in Javascript";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    inherit (nodejs.meta) platforms;
+  };
+})
+# TODO: install docs and other stuff
diff --git a/pkgs/development/interpreters/bqn/mlochbaum-bqn/001-libbqn-path.patch b/pkgs/development/interpreters/bqn/mlochbaum-bqn/001-libbqn-path.patch
deleted file mode 100644
index b23c3de44af6..000000000000
--- a/pkgs/development/interpreters/bqn/mlochbaum-bqn/001-libbqn-path.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff -Naur source-old/bqn.js source-new/bqn.js
---- source-old/bqn.js	1969-12-31 21:00:01.000000000 -0300
-+++ source-new/bqn.js	2021-10-03 01:28:00.268998916 -0300
-@@ -4,7 +4,7 @@
- let path = require('path');
- let fs = require('fs');
- 
--let bqn = require("./docs/bqn.js");
-+let bqn = require("@libbqn@");
- module.exports = bqn;
- let {fmt,fmtErr,sysvals,sysargs,makebqn,makerepl}=bqn;
- let {has,list,str,unstr,dynsys,req1str,makens}=bqn.util;
diff --git a/pkgs/development/interpreters/bqn/mlochbaum-bqn/default.nix b/pkgs/development/interpreters/bqn/mlochbaum-bqn/default.nix
deleted file mode 100644
index ca9a99c67e63..000000000000
--- a/pkgs/development/interpreters/bqn/mlochbaum-bqn/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ lib
-, stdenvNoCC
-, fetchFromGitHub
-, makeWrapper
-, nodejs
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "bqn";
-  version = "0-unstable-2024-05-13";
-
-  src = fetchFromGitHub {
-    owner = "mlochbaum";
-    repo = "BQN";
-    rev = "c971a177421d532a13c4b7515535552df19681e1";
-    hash = "sha256-Fru1IIb4IxBQxrEEBoRYStxBqYJJqd+Q+Hwyk++QA68=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  buildInputs = [ nodejs ];
-
-  patches = [
-    # Creates a @libbqn@ substitution variable, to be filled in postFixup
-    ./001-libbqn-path.patch
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share/bqn
-    cp bqn.js $out/share/bqn/bqn.js
-    cp docs/bqn.js $out/share/bqn/libbqn.js
-
-    makeWrapper "${lib.getBin nodejs}/bin/node" "$out/bin/mbqn" \
-      --add-flags "$out/share/bqn/bqn.js"
-
-    ln -s $out/bin/mbqn $out/bin/bqn
-
-    runHook postInstall
-  '';
-
-  postFixup = ''
-    substituteInPlace $out/share/bqn/bqn.js \
-      --subst-var-by "libbqn" "$out/share/bqn/libbqn.js"
-  '';
-
-  dontConfigure = true;
-
-  dontBuild = true;
-
-  strictDeps = true;
-
-  meta = {
-    homepage = "https://github.com/mlochbaum/BQN/";
-    description = "The original BQN implementation in Javascript";
-    license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    inherit (nodejs.meta) platforms;
-  };
-})
-# TODO: install docs and other stuff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47bf66cd84be..3f3be8c6c9fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17062,7 +17062,7 @@ with pkgs;
 
   # BQN interpreters and compilers
 
-  mbqn = callPackage ../development/interpreters/bqn/mlochbaum-bqn { };
+  mbqn = bqn;
 
   cbqn = cbqn-bootstrap.phase2;
   cbqn-replxx = cbqn-bootstrap.phase2-replxx;
