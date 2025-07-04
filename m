From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.pywatchman: fix broken --replace logic
Date: Fri, 04 Jul 2025 14:14:41 +0000
Message-ID: <422428.patch.9769782205c1@nixpkgs.nixlore.dev>
In-Reply-To: <422428@nixpkgs.nixlore.dev>
References: <422428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422428/commits/9769782205c176e265e2c9e4d393548cdee9e148
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywatchman/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pywatchman/default.nix b/pkgs/development/python-modules/pywatchman/default.nix
index f51d3c2dbce5..65e678dec000 100644
--- a/pkgs/development/python-modules/pywatchman/default.nix
+++ b/pkgs/development/python-modules/pywatchman/default.nix
@@ -2,22 +2,26 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   watchman,
 }:
 
 buildPythonPackage rec {
   pname = "pywatchman";
   version = "2.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-JTVNnjZH+UQRpME+UQyDoc7swXl3sFJbpBsW5wGceww=";
   };
 
+  build-system = [ setuptools ];
+
   postPatch = ''
-    substituteInPlace pywatchman/__init__.py \
-      --replace "'watchman'" "'${watchman}/bin/watchman'"
+    substituteInPlace pywatchman/__init__.py --replace-fail \
+      'os.environ.get("WATCHMAN_BINARY", "watchman")' \
+      'os.environ.get("WATCHMAN_BINARY", "${lib.getExe watchman}")' \
   '';
 
   # No tests in archive
