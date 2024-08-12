From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/28] python311Packages.envoy-reader: modernize
Date: Mon, 12 Aug 2024 02:01:56 +0000
Message-ID: <334030.patch.e186dcb118a2@nixpkgs.nixlore.dev>
In-Reply-To: <334030@nixpkgs.nixlore.dev>
References: <334030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334030/commits/e186dcb118a29945b9b1064dd38f4d0357923487
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/envoy-reader/default.nix          | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/envoy-reader/default.nix b/pkgs/development/python-modules/envoy-reader/default.nix
index 3f91c0c69e6a..46a8249d9e2f 100644
--- a/pkgs/development/python-modules/envoy-reader/default.nix
+++ b/pkgs/development/python-modules/envoy-reader/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   envoy-utils,
   fetchFromGitHub,
+  setuptools,
   httpx,
   pyjwt,
   pytest-asyncio,
@@ -16,7 +17,7 @@
 buildPythonPackage rec {
   pname = "envoy-reader";
   version = "0.21.3";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -27,7 +28,9 @@ buildPythonPackage rec {
     hash = "sha256-aIpZ4ln4L57HwK8H0FqsyNnXosnAp3ingrJI6/MPS90=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     beautifulsoup4
     envoy-utils
     httpx
@@ -41,10 +44,11 @@ buildPythonPackage rec {
     respx
   ];
 
+  pythonRelaxDeps = [ "pyjwt" ];
+
   postPatch = ''
     substituteInPlace setup.py \
-      --replace "pytest-runner>=5.2" "" \
-      --replace "pyjwt==2.1.0" "pyjwt>=2.1.0"
+      --replace-fail "pytest-runner>=5.2" ""
   '';
 
   pythonImportsCheck = [ "envoy_reader" ];
