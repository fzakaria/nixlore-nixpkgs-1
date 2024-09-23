From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ejs: 3.1.9 -> 3.1.10 - Removed \`rec\` - Removed \`with lib;\` - Added momeemt to maintainers - Formatted via nixfmt-rfc-style
Date: Mon, 23 Sep 2024 05:05:13 +0000
Message-ID: <343876.patch.7a3290b85e5c@nixpkgs.nixlore.dev>
In-Reply-To: <343876@nixpkgs.nixlore.dev>
References: <343876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343876/commits/7a3290b85e5cb13adfc56679ed5b9b1e82003c89
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ej/ejs/package.nix        | 37 ++++++++++++++++++++++++++
 pkgs/development/tools/ejs/default.nix | 34 -----------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 37 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/ej/ejs/package.nix
 delete mode 100644 pkgs/development/tools/ejs/default.nix

diff --git a/pkgs/by-name/ej/ejs/package.nix b/pkgs/by-name/ej/ejs/package.nix
new file mode 100644
index 000000000000..90934f9002ec
--- /dev/null
+++ b/pkgs/by-name/ej/ejs/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+let
+  version = "3.1.10";
+in
+buildNpmPackage {
+  pname = "ejs";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "mde";
+    repo = "ejs";
+    rev = "v${version}";
+    hash = "sha256-3Rq+7oiYJlIY7sGPasx728sz2zj0ndAvKpHGsQX4tlc=";
+  };
+
+  npmDepsHash = "sha256-829eWfJiMw9KRlhdmzD0ha//bgUQ5nPEzO+ayUPLxXY=";
+
+  buildPhase = ''
+    runHook preBuild
+
+    ./node_modules/.bin/jake build
+
+    runHook postBuild
+  '';
+
+  meta = {
+    description = "Embedded JavaScript templates";
+    homepage = "http://ejs.co";
+    license = lib.licenses.asl20;
+    mainProgram = "ejs";
+    maintainers = with lib.maintainers; [ momeemt ];
+  };
+}
diff --git a/pkgs/development/tools/ejs/default.nix b/pkgs/development/tools/ejs/default.nix
deleted file mode 100644
index b9242836b62b..000000000000
--- a/pkgs/development/tools/ejs/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{ lib
-, buildNpmPackage
-, fetchFromGitHub
-}:
-
-buildNpmPackage rec {
-  pname = "ejs";
-  version = "3.1.9";
-
-  src = fetchFromGitHub {
-    owner = "mde";
-    repo = "ejs";
-    rev = "v${version}";
-    hash = "sha256-bOZclhsnV3onxc32ZGfLpuGS5Jz6S12/BmkmwL4M6Dg=";
-  };
-
-  npmDepsHash = "sha256-829eWfJiMw9KRlhdmzD0ha//bgUQ5nPEzO+ayUPLxXY=";
-
-  buildPhase = ''
-    runHook preBuild
-
-    ./node_modules/.bin/jake build
-
-    runHook postBuild
-  '';
-
-  meta = {
-    description = "Embedded JavaScript templates";
-    homepage = "http://ejs.co";
-    license = lib.licenses.asl20;
-    mainProgram = "ejs";
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20802383bd4c..6c68e398aa08 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1674,8 +1674,6 @@ with pkgs;
 
   crypto-tracker = callPackage ../tools/misc/crypto-tracker { };
 
-  ejs = callPackage ../development/tools/ejs { };
-
   ejson2env = callPackage ../tools/admin/ejson2env { };
 
   davinci-resolve = callPackage ../applications/video/davinci-resolve { };
