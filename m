From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.tweepy: refactor
Date: Thu, 16 Jan 2025 08:11:00 +0000
Message-ID: <374245.patch.d84910687ac7@nixpkgs.nixlore.dev>
In-Reply-To: <374245@nixpkgs.nixlore.dev>
References: <374245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374245/commits/d84910687ac74f312b992ce4f15b6b4761c85047
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tweepy/default.nix         | 26 ++++++++++++-------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/tweepy/default.nix b/pkgs/development/python-modules/tweepy/default.nix
index 0a79f8da0283..7b1e18f0ebcf 100644
--- a/pkgs/development/python-modules/tweepy/default.nix
+++ b/pkgs/development/python-modules/tweepy/default.nix
@@ -9,37 +9,43 @@
   pythonOlder,
   requests,
   requests-oauthlib,
-  six,
+  setuptools,
   vcrpy,
 }:
 
 buildPythonPackage rec {
   pname = "tweepy";
   version = "4.15.0";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
+    owner = "tweepy";
+    repo = "tweepy";
     tag = "v${version}";
     hash = "sha256-vbiMwaJh4cN7OY7eYu2s8azs3A0KXvW/kRPVCx50ZVA=";
   };
 
-  propagatedBuildInputs = [
-    aiohttp
-    async-lru
+  build-system = [ setuptools ];
+
+  dependencies = [
     oauthlib
     requests
     requests-oauthlib
-    six
   ];
 
+  optional-dependencies = {
+    async = [
+      aiohttp
+      async-lru
+    ];
+  };
+
   nativeCheckInputs = [
     pytestCheckHook
     vcrpy
-  ];
+  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   pythonImportsCheck = [ "tweepy" ];
 
