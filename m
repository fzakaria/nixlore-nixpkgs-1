From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.datauri: 2.1.1 -> 2.2.0
Date: Sun, 21 Jul 2024 10:13:57 +0000
Message-ID: <328878.patch.e492adefbc46@nixpkgs.nixlore.dev>
In-Reply-To: <328878@nixpkgs.nixlore.dev>
References: <328878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328878/commits/e492adefbc460013aad16a74cb6222294ad5aeea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datauri/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/datauri/default.nix b/pkgs/development/python-modules/datauri/default.nix
index 58fec0584968..4bf82cf464ca 100644
--- a/pkgs/development/python-modules/datauri/default.nix
+++ b/pkgs/development/python-modules/datauri/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "datauri";
-  version = "2.1.1";
+  version = "2.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "fcurella";
     repo = "python-datauri";
     rev = "refs/tags/v${version}";
-    hash = "sha256-+R1J4IjJ+Vf/+V2kiZyIyAqTAgGLTMJjGePyVRuO5rs=";
+    hash = "sha256-9BCYC8PW44pB348kkH7aB1YqXXN1VNcBHphlN503M6g=";
   };
 
   build-system = [ setuptools ];
@@ -34,11 +34,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "datauri" ];
 
-  disabledTests = [
-    # Test is incompatible with pydantic >=2
-    "test_pydantic"
-  ];
-
   meta = with lib; {
     description = "Module for Data URI manipulation";
     homepage = "https://github.com/fcurella/python-datauri";
