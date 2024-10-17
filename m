From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cx-freeze: revert disable check from #340104
Date: Thu, 17 Oct 2024 06:19:27 +0000
Message-ID: <349213.patch.d35473d67c23@nixpkgs.nixlore.dev>
In-Reply-To: <349213@nixpkgs.nixlore.dev>
References: <349213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349213/commits/d35473d67c23d332013dcc0b76c9819bb6595b8b
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cx-freeze/default.nix      | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/cx-freeze/default.nix b/pkgs/development/python-modules/cx-freeze/default.nix
index d8e05e3e70fe..f153fe92a760 100644
--- a/pkgs/development/python-modules/cx-freeze/default.nix
+++ b/pkgs/development/python-modules/cx-freeze/default.nix
@@ -9,6 +9,7 @@
   setuptools,
   filelock,
   wheel,
+  typing-extensions,
   patchelf,
 }:
 
@@ -17,7 +18,7 @@ buildPythonPackage rec {
   version = "7.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     pname = "cx_freeze";
@@ -40,13 +41,17 @@ buildPythonPackage rec {
 
   buildInputs = [ ncurses ];
 
-  dependencies = [
-    distutils
-    filelock
-    packaging
-    setuptools
-    wheel
-  ];
+  dependencies =
+    [
+      distutils
+      filelock
+      packaging
+      setuptools
+      wheel
+    ]
+    ++ lib.optionals (pythonOlder "3.10") [
+      typing-extensions
+    ];
 
   makeWrapperArgs = [
     "--prefix"
