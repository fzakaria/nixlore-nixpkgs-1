From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.binwalk: refactor and remove nose
Date: Sun, 26 May 2024 05:53:50 +0000
Message-ID: <314763.patch.d30e5b026326@nixpkgs.nixlore.dev>
In-Reply-To: <314763@nixpkgs.nixlore.dev>
References: <314763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314763/commits/d30e5b02632629a3390e31d7d39c6236d6afb9ba
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/binwalk/default.nix            | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/binwalk/default.nix b/pkgs/development/python-modules/binwalk/default.nix
index 1e3a4ec08187..a5879ec9fd64 100644
--- a/pkgs/development/python-modules/binwalk/default.nix
+++ b/pkgs/development/python-modules/binwalk/default.nix
@@ -16,16 +16,18 @@
   sasquatch,
   squashfsTools,
   matplotlib,
-  nose,
   pycrypto,
+  pynose,
   pyqtgraph,
+  setuptools,
+  pytestCheckHook,
   visualizationSupport ? false,
 }:
 
 buildPythonPackage rec {
   pname = "binwalk${lib.optionalString visualizationSupport "-full"}";
   version = "2.3.4";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ReFirmLabs";
@@ -45,6 +47,8 @@ buildPythonPackage rec {
     })
   ];
 
+  build-system = [ setuptools ];
+
   propagatedBuildInputs =
     [
       zlib
@@ -78,7 +82,12 @@ buildPythonPackage rec {
     HOME=$(mktemp -d)
   '';
 
-  nativeCheckInputs = [ nose ];
+  nativeCheckInputs = [
+    pynose
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [ "testing/tests" ];
 
   pythonImportsCheck = [ "binwalk" ];
 
