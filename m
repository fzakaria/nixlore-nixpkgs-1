From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.types-lxml: adjust inputs
Date: Sat, 17 May 2025 21:42:43 +0000
Message-ID: <408158.patch.c8f871d2ba0f@nixpkgs.nixlore.dev>
In-Reply-To: <408158@nixpkgs.nixlore.dev>
References: <408158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408158/commits/c8f871d2ba0f9645f303e6ecba0aeb43e61e8330
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-lxml/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-lxml/default.nix b/pkgs/development/python-modules/types-lxml/default.nix
index df8cc5976f63..a0e03f05ca78 100644
--- a/pkgs/development/python-modules/types-lxml/default.nix
+++ b/pkgs/development/python-modules/types-lxml/default.nix
@@ -13,7 +13,6 @@
   pyright,
   pytestCheckHook,
   typeguard,
-  types-beautifulsoup4,
   types-html5lib,
   typing-extensions,
   urllib3,
@@ -31,11 +30,13 @@ buildPythonPackage rec {
     hash = "sha256-dA9sspqEChHarwk2LrK2F7Ehri2ffjOlGk3nj4KFsfU=";
   };
 
+  pythonRelaxDeps = [ "beautifulsoup4" ];
+
   build-system = [ pdm-backend ];
 
   dependencies = [
     cssselect
-    types-beautifulsoup4
+    beautifulsoup4
     types-html5lib
     typing-extensions
   ];
