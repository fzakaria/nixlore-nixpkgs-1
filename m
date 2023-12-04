From: "Matt Fawcett" <matt.fawcett@formstack.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.PyMySQL: 1.0.2 -> 1.1.0
Date: Mon, 04 Dec 2023 18:04:44 +0000
Message-ID: <272096.patch.6d490c535e2a@nixpkgs.nixlore.dev>
In-Reply-To: <272096@nixpkgs.nixlore.dev>
References: <272096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272096/commits/6d490c535e2ababbd0c2fc97211748e13947adb4
X-GitHub-Login: mattfawcett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymysql/default.nix        | 22 +++++++++++++------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pymysql/default.nix b/pkgs/development/python-modules/pymysql/default.nix
index 888b5b9d309c..a6edc03c6598 100644
--- a/pkgs/development/python-modules/pymysql/default.nix
+++ b/pkgs/development/python-modules/pymysql/default.nix
@@ -1,22 +1,30 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , cryptography
+, setuptools
+, build
 }:
 
 buildPythonPackage rec {
   pname = "PyMySQL";
-  version = "1.0.2";
+  version = "1.1.0";
+  format = "pyproject";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "816927a350f38d56072aeca5dfb10221fe1dc653745853d30a216637f5d7ad36";
+  src = fetchFromGitHub {
+    inherit pname;
+    owner = "PyMySQL";
+    repo = "PyMySQL";
+    rev = "v${version}";
+    sha256 = "sha256-j9RF4vPIFg6RvV5xREL71RAlXM7YWP0LULghlZC/1yA=";
   };
 
   propagatedBuildInputs = [ cryptography ];
 
-  # Wants to connect to MySQL
-  doCheck = false;
+  nativeBuildInputs = [
+    setuptools
+    build
+  ];
 
   meta = with lib; {
     description = "Pure Python MySQL Client";
