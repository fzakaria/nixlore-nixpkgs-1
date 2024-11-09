From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.objprint: add changelog to meta
Date: Sat, 09 Nov 2024 06:36:48 +0000
Message-ID: <354693.patch.972dfa3efafc@nixpkgs.nixlore.dev>
In-Reply-To: <354693@nixpkgs.nixlore.dev>
References: <354693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354693/commits/972dfa3efafc9831292ebee158bd92aca79a00e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/objprint/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/objprint/default.nix b/pkgs/development/python-modules/objprint/default.nix
index a8e2bce97a53..f7721b6afac8 100644
--- a/pkgs/development/python-modules/objprint/default.nix
+++ b/pkgs/development/python-modules/objprint/default.nix
@@ -18,21 +18,16 @@ buildPythonPackage rec {
     hash = "sha256-+OS034bikrKy4F27b6ic97fHTW6rSMxQ0dx4caF6cUM=";
   };
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  pythonImportsCheck = [
-    "objprint"
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
+  pythonImportsCheck = [ "objprint" ];
 
   meta = {
     description = "Library that can print Python objects in human readable format";
     homepage = "https://github.com/gaogaotiantian/objprint";
+    changelog = "https://github.com/gaogaotiantian/objprint/releases/tag/${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ drupol ];
   };
