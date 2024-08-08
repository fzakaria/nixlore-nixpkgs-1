From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dict2xml: 1.7.5 -> 1.7.6
Date: Thu, 08 Aug 2024 02:24:09 +0000
Message-ID: <333135.patch.e32307360e74@nixpkgs.nixlore.dev>
In-Reply-To: <333135@nixpkgs.nixlore.dev>
References: <333135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333135/commits/e32307360e746a5738562e6c850bff7a373afa55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dict2xml/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/dict2xml/default.nix b/pkgs/development/python-modules/dict2xml/default.nix
index 6887f8a13ac7..922fbf9ca610 100644
--- a/pkgs/development/python-modules/dict2xml/default.nix
+++ b/pkgs/development/python-modules/dict2xml/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "dict2xml";
-  version = "1.7.5";
+  version = "1.7.6";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -17,12 +17,12 @@ buildPythonPackage rec {
     owner = "delfick";
     repo = "python-dict2xml";
     rev = "refs/tags/release-${version}";
-    hash = "sha256-GNvG1VFz/qkkTrKleMrq8n6kcIYtfhUlQMyCqH9uQzw=";
+    hash = "sha256-5GnIVpG2xHKYv27sSjjmm8JsZ1YR9Mvc3SqE4SnE84o=";
   };
 
-  nativeBuildInputs = [ hatchling ];
+  build-system = [ hatchling ];
 
-  # Tests are inplemented in a custom DSL (RSpec)
+  # Tests are implemented in a custom DSL (RSpec)
   doCheck = false;
 
   pythonImportsCheck = [ "dict2xml" ];
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Library to convert a Python dictionary into an XML string";
     homepage = "https://github.com/delfick/python-dict2xml";
-    changelog = "https://github.com/delfick/python-dict2xml/releases/tag/release-${version}";
+    changelog = "https://github.com/delfick/python-dict2xml/blob/${src.rev}/README.rst#changelog";
     license = licenses.mit;
     maintainers = with maintainers; [ johnazoidberg ];
   };
