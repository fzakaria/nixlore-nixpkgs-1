From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.safe-pysha3: 1.0.4 -> 1.0.5
Date: Wed, 25 Jun 2025 15:24:44 +0000
Message-ID: <419926.patch.4d3073ab5a26@nixpkgs.nixlore.dev>
In-Reply-To: <419926@nixpkgs.nixlore.dev>
References: <419926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419926/commits/4d3073ab5a26b0468ac82f5c768571bff3b29d15
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/safe-pysha3/default.nix    | 23 ++++++++++---------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/safe-pysha3/default.nix b/pkgs/development/python-modules/safe-pysha3/default.nix
index be79b88ef4ad..11b18b6c3237 100644
--- a/pkgs/development/python-modules/safe-pysha3/default.nix
+++ b/pkgs/development/python-modules/safe-pysha3/default.nix
@@ -2,31 +2,32 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "safe-pysha3";
-  version = "1.0.4";
-  format = "setuptools";
-  disabled = pythonOlder "3.8";
+  version = "1.0.5";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-5CkUax7dGYssqTSiBGplZWxdMbDsiUu9YFUSf03q/xc=";
+    pname = "safe_pysha3";
+    inherit version;
+    hash = "sha256-iM6q1q9La97NL1SzGtDl5eIQ1PXsq7G9H9NTmtYbe/E=";
   };
 
-  # AttributeError: 'Keccak_224Tests' object has no attribute 'failIf'.
-  postPatch = ''
-    substituteInPlace tests.py \
-      --replace "failIf" "assertFalse"
-  '';
+  build-system = [
+    setuptools
+  ];
 
   pythonImportsCheck = [ "sha3" ];
 
   meta = {
     changelog = "https://github.com/5afe/pysha3/releases/tag/v${version}";
-    description = "SHA-3 (Keccak) for Python 3.9 - 3.11";
+    description = "SHA-3 (Keccak) for Python 3.9 - 3.13";
     homepage = "https://github.com/5afe/pysha3";
     license = lib.licenses.psfl;
     maintainers = with lib.maintainers; [ wegank ];
