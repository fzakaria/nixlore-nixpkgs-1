From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typing-extensions: 4.13.0 -> 4.13.2
Date: Tue, 08 Apr 2025 13:00:20 +0000
Message-ID: <397082.patch.361853ae4ebc@nixpkgs.nixlore.dev>
In-Reply-To: <397082@nixpkgs.nixlore.dev>
References: <397082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397082/commits/361853ae4ebc5eb71db8a7eafe529562bb559e3c
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typing-extensions/default.nix             | 20 +++++++------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/typing-extensions/default.nix b/pkgs/development/python-modules/typing-extensions/default.nix
index a863e87c0167..b31e894e59db 100644
--- a/pkgs/development/python-modules/typing-extensions/default.nix
+++ b/pkgs/development/python-modules/typing-extensions/default.nix
@@ -1,9 +1,8 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   flit-core,
-  pythonOlder,
 
   # reverse dependencies
   mashumaro,
@@ -12,23 +11,18 @@
 
 buildPythonPackage rec {
   pname = "typing-extensions";
-  version = "4.13.0";
+  version = "4.13.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
-  src = fetchPypi {
-    pname = "typing_extensions";
-    inherit version;
-    hash = "sha256-CkrFWlggeJ2H4pdyfSKYZsllD2UhtkIGQTxPutok2Vs=";
+  src = fetchFromGitHub {
+    owner = "python";
+    repo = "typing_extensions";
+    tag = version;
+    hash = "sha256-6wG+f0+sGI3sWy4EYeWDTffLicMiIkACHwrw0oP4Z1w=";
   };
 
   nativeBuildInputs = [ flit-core ];
 
-  # Tests are not part of PyPI releases. GitHub source can't be used
-  # as it ends with an infinite recursion
-  doCheck = false;
-
   pythonImportsCheck = [ "typing_extensions" ];
 
   passthru.tests = {
