From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python313Packages.python-binance: refactor
Date: Sat, 08 Feb 2025 12:35:40 +0000
Message-ID: <380346.patch.52b40d9a9767@nixpkgs.nixlore.dev>
In-Reply-To: <380346@nixpkgs.nixlore.dev>
References: <380346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380346/commits/52b40d9a9767ce964b7cc47e1492db82f799f66d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-binance/default.nix         | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-binance/default.nix b/pkgs/development/python-modules/python-binance/default.nix
index 4785b79d2195..77db7394f7e1 100644
--- a/pkgs/development/python-modules/python-binance/default.nix
+++ b/pkgs/development/python-modules/python-binance/default.nix
@@ -13,24 +13,27 @@
   requests,
   six,
   ujson,
+  setuptools,
   websockets,
 }:
 
 buildPythonPackage rec {
   pname = "python-binance";
   version = "1.0.27";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "sammchardy";
-    repo = pname;
+    repo = "python-binance";
     tag = "v${version}";
     hash = "sha256-nsJuHxPXhMBRY4BUDDLj5sHK/GuJA0pBU3RGUDxVm50=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     aiohttp
     dateparser
     requests
