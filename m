From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.serpent: refactor
Date: Sat, 19 Oct 2024 07:37:02 +0000
Message-ID: <349719.patch.d4c4e2312ca8@nixpkgs.nixlore.dev>
In-Reply-To: <349719@nixpkgs.nixlore.dev>
References: <349719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349719/commits/d4c4e2312ca8d0579b5767fc55f5a9a197abd37e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/serpent/default.nix          | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/serpent/default.nix b/pkgs/development/python-modules/serpent/default.nix
index f6ddf5540703..9a1708593f32 100644
--- a/pkgs/development/python-modules/serpent/default.nix
+++ b/pkgs/development/python-modules/serpent/default.nix
@@ -1,25 +1,27 @@
 {
   lib,
+  attrs,
   buildPythonPackage,
   fetchPypi,
-  isPy27,
-  enum34,
-  attrs,
-  pytz,
   pytestCheckHook,
+  pythonOlder,
+  pytz,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "serpent";
   version = "1.41";
-  format = "setuptools";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-BAcDX+PGZEOH1Iz/FGfVqp/v+BTQc3K3hnftDuPtcJU=";
   };
 
-  propagatedBuildInputs = lib.optionals isPy27 [ enum34 ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [
     attrs
@@ -27,9 +29,12 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pythonImportsCheck = [ "serpent" ];
+
   meta = with lib; {
     description = "Simple serialization library based on ast.literal_eval";
     homepage = "https://github.com/irmen/Serpent";
+    changelog = "https://github.com/irmen/Serpent/releases/tag/serpent-${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ prusnak ];
   };
