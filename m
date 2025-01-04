From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.xcffib: refactor
Date: Sat, 04 Jan 2025 12:34:15 +0000
Message-ID: <370843.patch.f8df118d0a58@nixpkgs.nixlore.dev>
In-Reply-To: <370843@nixpkgs.nixlore.dev>
References: <370843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370843/commits/f8df118d0a5803d6fea14b24fb9f337707363aef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xcffib/default.nix            | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/xcffib/default.nix b/pkgs/development/python-modules/xcffib/default.nix
index 737c55e71eee..3a59531f4459 100644
--- a/pkgs/development/python-modules/xcffib/default.nix
+++ b/pkgs/development/python-modules/xcffib/default.nix
@@ -1,6 +1,8 @@
 {
   lib,
   buildPythonPackage,
+  isPyPy,
+  setuptools,
   cffi,
   fetchPypi,
   pytestCheckHook,
@@ -11,7 +13,7 @@
 buildPythonPackage rec {
   pname = "xcffib";
   version = "1.7.1";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.10";
 
@@ -25,9 +27,9 @@ buildPythonPackage rec {
     sed -e 's,ffi\.dlopen(,&"${xorg.libxcb.out}/lib/" + ,' -i xcffib/__init__.py
   '';
 
-  propagatedNativeBuildInputs = [ cffi ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ cffi ];
+  dependencies = lib.optionals (!isPyPy) [ cffi ];
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -45,12 +47,12 @@ buildPythonPackage rec {
   # Tests use xvfb
   __darwinAllowLocalNetworking = true;
 
-  meta = with lib; {
+  meta = {
     description = "Drop in replacement for xpyb, an XCB python binding";
     homepage = "https://github.com/tych0/xcffib";
     changelog = "https://github.com/tych0/xcffib/releases/tag/v${version}";
-    license = licenses.asl20;
-    platforms = platforms.linux ++ platforms.darwin ++ platforms.windows;
-    maintainers = with maintainers; [ kamilchm ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin ++ lib.platforms.windows;
+    maintainers = with lib.maintainers; [ kamilchm ];
   };
 }
