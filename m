From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/89] python312Packages.pyotgw: 2.2.0 -> 2.2.1
Date: Thu, 26 Sep 2024 17:47:25 +0000
Message-ID: <344699.patch.1685e3c661d8@nixpkgs.nixlore.dev>
In-Reply-To: <344699@nixpkgs.nixlore.dev>
References: <344699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344699/commits/1685e3c661d8e53eb897b0c6318d28f89b9e1d6e
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mvn23/pyotgw/blob/2.2.1/CHANGELOG.md
---
 pkgs/development/python-modules/pyotgw/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyotgw/default.nix b/pkgs/development/python-modules/pyotgw/default.nix
index 03a07846b89b..322e915b9be9 100644
--- a/pkgs/development/python-modules/pyotgw/default.nix
+++ b/pkgs/development/python-modules/pyotgw/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "pyotgw";
-  version = "2.2.0";
+  version = "2.2.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "mvn23";
     repo = "pyotgw";
     rev = "refs/tags/${version}";
-    hash = "sha256-SowM+glni1PGkM87JT9+QWTD4Tu9XmsfXg99GZzSCJM=";
+    hash = "sha256-jms7uSeafLxq26E9pyVVXtnW7yYD0OrU4KrXxTXoC4M=";
   };
 
   build-system = [ setuptools ];
@@ -34,6 +34,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pyotgw" ];
 
+  disabledTests = [
+    # Tests require network access
+    "connect_timeouterror"
+  ];
+
   meta = with lib; {
     description = "Python module to interact the OpenTherm Gateway";
     homepage = "https://github.com/mvn23/pyotgw";
