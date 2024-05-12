From: "Pyrox" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.blessings: nose -> disabled tests
Date: Sun, 12 May 2024 19:45:27 +0000
Message-ID: <311156.patch.2275343ee11f@nixpkgs.nixlore.dev>
In-Reply-To: <311156@nixpkgs.nixlore.dev>
References: <311156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311156/commits/2275343ee11f7b6f94ab41712e0c635896556545
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See upstream PR #165 for details
---
 .../python-modules/blessings/default.nix      | 26 +++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/blessings/default.nix b/pkgs/development/python-modules/blessings/default.nix
index d4d4e887ce11..0a4aaeb80335 100644
--- a/pkgs/development/python-modules/blessings/default.nix
+++ b/pkgs/development/python-modules/blessings/default.nix
@@ -3,33 +3,33 @@
   buildPythonPackage,
   fetchPypi,
   six,
-  nose,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "blessings";
   version = "1.7";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "98e5854d805f50a5b58ac2333411b0482516a8210f23f43308baeb58d77c157d";
+    hash = "sha256-mOWFTYBfUKW1isIzNBGwSCUWqCEPI/QzCLrrWNd8FX0=";
   };
 
-  # 4 failing tests, 2to3
-  doCheck = false;
+  build-system = [ setuptools ];
+
+  dependencies = [ six ];
 
-  propagatedBuildInputs = [ six ];
-  nativeCheckInputs = [ nose ];
+  # Running tests produces a failure that's not able to be patched easily.
+  # See PR #165 in the repo for the package for more information.
+  doCheck = false;
 
-  checkPhase = ''
-    nosetests
-  '';
+  pythonImportsCheck = [ "blessings" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/erikrose/blessings";
     description = "Thin, practical wrapper around terminal coloring, styling, and positioning";
-    license = licenses.mit;
-    maintainers = with maintainers; [ domenkozar ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ domenkozar ];
   };
 }
