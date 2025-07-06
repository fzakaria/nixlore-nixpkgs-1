From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongosh: 2.5.2 -> 2.5.5
Date: Sun, 06 Jul 2025 03:42:16 +0000
Message-ID: <422849.patch.0143d5369e7b@nixpkgs.nixlore.dev>
In-Reply-To: <422849@nixpkgs.nixlore.dev>
References: <422849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422849/commits/0143d5369e7bb64a5e522e372f593f4518a96089
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mongosh/package.nix | 27 ++++++---------------------
 pkgs/by-name/mo/mongosh/update.sh   |  8 ++++++++
 2 files changed, 14 insertions(+), 21 deletions(-)
 create mode 100755 pkgs/by-name/mo/mongosh/update.sh

diff --git a/pkgs/by-name/mo/mongosh/package.nix b/pkgs/by-name/mo/mongosh/package.nix
index abf498209599..1edaf93a10c2 100644
--- a/pkgs/by-name/mo/mongosh/package.nix
+++ b/pkgs/by-name/mo/mongosh/package.nix
@@ -2,32 +2,23 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  testers,
-  nix-update-script,
-  fetchpatch,
 }:
 
 buildNpmPackage (finalAttrs: {
   pname = "mongosh";
-  version = "2.5.2";
+  version = "2.5.5";
 
   src = fetchFromGitHub {
     owner = "mongodb-js";
     repo = "mongosh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0rol41XNdpfVRGY8KXFmQ0GHg5QqgnCaF21ZFyxfKeQ=";
+    hash = "sha256-dngguv/ShxwfFpbYyyfJ1SmQhSgEsDOKcRSXdjsfcmo=";
   };
 
-  npmDepsHash = "sha256-J4/CU+gdT/qecM1JwafLBewQjYdaONq/k4ax3Jw34XY=";
+  npmDepsHash = "sha256-W5qq3XUV+x0Ko1Ftp2JTHbaOSGsSG5a7qABthtnaU4o=";
 
   patches = [
     ./disable-telemetry.patch
-
-    # For tagged version 2.5.2
-    (fetchpatch {
-      url = "https://github.com/mongodb-js/mongosh/commit/8e775b58b95f1d7c0a3de9c677e957a40213da6a.patch";
-      hash = "sha256-Q80QuzC7JN6uqyjk7YuUljXm+365AwYRV5cct9TefUc=";
-    })
   ];
 
   npmFlags = [
@@ -45,15 +36,9 @@ buildNpmPackage (finalAttrs: {
   '';
 
   passthru = {
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-    };
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        "^v(\\d+\\.\\d+\\.\\d+)$"
-      ];
-    };
+    # Version testing is skipped because upstream often forgets to update the version.
+
+    updateScript = ./update.sh;
   };
 
   meta = {
diff --git a/pkgs/by-name/mo/mongosh/update.sh b/pkgs/by-name/mo/mongosh/update.sh
new file mode 100755
index 000000000000..96d1117fd2be
--- /dev/null
+++ b/pkgs/by-name/mo/mongosh/update.sh
@@ -0,0 +1,8 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl nix-update jq
+
+# GitHub tags include many unrelated subpackage versions, making it unreliable to determine the latest mongosh version.
+# Fetch the latest mongosh version directly from the npm registry instead.
+version="$(curl -fsSL https://registry.npmjs.org/mongosh/latest | jq -r ".version")"
+
+nix-update --version "$version" mongosh
