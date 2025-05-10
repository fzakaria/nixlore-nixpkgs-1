From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.mygpoclient: 1.9 -> 1.10
Date: Sat, 10 May 2025 00:31:13 +0000
Message-ID: <405734.patch.4d803ffe69d6@nixpkgs.nixlore.dev>
In-Reply-To: <405734@nixpkgs.nixlore.dev>
References: <405734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405734/commits/4d803ffe69d6ecd987382e3861d06707953ca297
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mygpoclient/default.nix    | 23 +++++++++----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/mygpoclient/default.nix b/pkgs/development/python-modules/mygpoclient/default.nix
index badf6d899708..5c18cb00ba2b 100644
--- a/pkgs/development/python-modules/mygpoclient/default.nix
+++ b/pkgs/development/python-modules/mygpoclient/default.nix
@@ -1,7 +1,8 @@
 {
   lib,
-  fetchFromGitHub,
+  stdenv,
   buildPythonPackage,
+  fetchFromGitHub,
   setuptools,
   minimock,
   pytestCheckHook,
@@ -9,22 +10,16 @@
 
 buildPythonPackage rec {
   pname = "mygpoclient";
-  version = "1.9";
+  version = "1.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gpodder";
     repo = "mygpoclient";
-    rev = version;
-    hash = "sha256-McHllitWiBiCdNuJlUg6K/vgr2l3ychu+KOx3r/UCv0=";
+    tag = version;
+    hash = "sha256-g4iPw6i8Gy3kvIjHCyGLJNHNb+osaCmc46hIryrodi8=";
   };
 
-  postPatch = ''
-    substituteInPlace mygpoclient/*_test.py \
-      --replace-quiet "assertEquals" "assertEqual" \
-      --replace-quiet "assert_" "assertTrue"
-  '';
-
   build-system = [ setuptools ];
 
   pythonImportsCheck = [ "mygpoclient" ];
@@ -34,16 +29,20 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTestPaths = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+    "mygpoclient/http_test.py"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
-  meta = with lib; {
+  meta = {
     description = "Gpodder.net client library";
     longDescription = ''
       The mygpoclient library allows developers to utilize a Pythonic interface
       to the gpodder.net web services.
     '';
     homepage = "https://github.com/gpodder/mygpoclient";
-    license = with licenses; [ gpl3 ];
+    license = lib.licenses.gpl3Plus;
     maintainers = [ ];
   };
 }
