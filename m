From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.mygpoclient: 1.8 -> 1.9
Date: Fri, 05 Jul 2024 05:56:11 +0000
Message-ID: <324734.patch.254b72612be4@nixpkgs.nixlore.dev>
In-Reply-To: <324734@nixpkgs.nixlore.dev>
References: <324734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324734/commits/254b72612be4bb03471acb5af81650dbd02034fb
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/gpodder/mygpoclient/compare/1.8...1.9
---
 .../python-modules/mygpoclient/default.nix    | 27 ++++++++++++-------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/mygpoclient/default.nix b/pkgs/development/python-modules/mygpoclient/default.nix
index ed6b434eb7e9..02f1f07ff6d1 100644
--- a/pkgs/development/python-modules/mygpoclient/default.nix
+++ b/pkgs/development/python-modules/mygpoclient/default.nix
@@ -1,33 +1,40 @@
 {
   lib,
-  stdenv,
   fetchFromGitHub,
   buildPythonPackage,
-  nose,
+  setuptools,
   minimock,
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "mypgoclient";
-  version = "1.8";
+  version = "1.9";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gpodder";
     repo = "mygpoclient";
     rev = version;
-    sha256 = "0aa28wc55x3rxa7clwfv5v5500ffyaq0vkxaa3v01y1r93dxkdvp";
+    hash = "sha256-McHllitWiBiCdNuJlUg6K/vgr2l3ychu+KOx3r/UCv0=";
   };
 
+  postPatch = ''
+    substituteInPlace mygpoclient/*_test.py \
+      --replace-quiet "assertEquals" "assertEqual" \
+      --replace-quiet "assert_" "assertTrue"
+  '';
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "mygpoclient" ];
+
   nativeCheckInputs = [
-    nose
     minimock
+    pytestCheckHook
   ];
 
-  checkPhase = ''
-    nosetests
-  '';
-
-  doCheck = (!stdenv.isDarwin);
+  __darwinAllowLocalNetworking = true;
 
   meta = with lib; {
     description = "Gpodder.net client library";
