From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.character-encoding-utils: refactor
Date: Sun, 19 May 2024 06:04:11 +0000
Message-ID: <312810.patch.7049481c0878@nixpkgs.nixlore.dev>
In-Reply-To: <312810@nixpkgs.nixlore.dev>
References: <312810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312810/commits/7049481c0878d4600ccceed2adbf24dba004ebb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../character-encoding-utils/default.nix      | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/character-encoding-utils/default.nix b/pkgs/development/python-modules/character-encoding-utils/default.nix
index 0aab3223ee3a..b1c42d3f0f2b 100644
--- a/pkgs/development/python-modules/character-encoding-utils/default.nix
+++ b/pkgs/development/python-modules/character-encoding-utils/default.nix
@@ -1,16 +1,16 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-, pytestCheckHook
-, pythonOlder
-, nix-update-script
 , hatch-vcs
 , hatchling
+, pytestCheckHook
+, pythonOlder
 }:
 
 buildPythonPackage rec {
   pname = "character-encoding-utils";
   version = "0.0.8";
+  pyproject = true;
 
   disabled = pythonOlder "3.11";
 
@@ -20,21 +20,22 @@ buildPythonPackage rec {
     hash = "sha256-UXX4L/x7fP37ZEFDCPc0KRNyx47xvwY0Jz+lfxzUulg=";
   };
 
-  format = "pyproject";
-
-  nativeBuildInputs = [
+  build-system = [
     hatch-vcs
     hatchling
   ];
 
-  checkInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
 
-  passthru.updateScript = nix-update-script { };
+  pythonImportsCheck = [
+    "character_encoding_utils"
+  ];
 
   meta = {
-    homepage = "https://github.com/TakWolf/character-encoding-utils";
     description = "Some character encoding utils";
-    platforms = lib.platforms.all;
+    homepage = "https://github.com/TakWolf/character-encoding-utils";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ h7x4 ];
   };
