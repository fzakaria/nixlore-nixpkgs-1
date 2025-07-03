From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/45] python3Packages.pyseventeentrack: 1.0.2 -> 1.1.1
Date: Thu, 03 Jul 2025 17:46:16 +0000
Message-ID: <422162.patch.db1443842db1@nixpkgs.nixlore.dev>
In-Reply-To: <422162@nixpkgs.nixlore.dev>
References: <422162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422162/commits/db1443842db13618bb73be91c4fd5ce6eea10eff
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shaiu/pyseventeentrack/releases/tag/v1.1.0
https://github.com/shaiu/pyseventeentrack/releases/tag/v1.1.1
---
 .../python-modules/pyseventeentrack/default.nix           | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyseventeentrack/default.nix b/pkgs/development/python-modules/pyseventeentrack/default.nix
index 0fcad12ddb9d..0cda377ed6bc 100644
--- a/pkgs/development/python-modules/pyseventeentrack/default.nix
+++ b/pkgs/development/python-modules/pyseventeentrack/default.nix
@@ -3,6 +3,7 @@
   aresponses,
   attrs,
   buildPythonPackage,
+  cryptography,
   fetchFromGitHub,
   lib,
   poetry-core,
@@ -12,21 +13,24 @@
 
 buildPythonPackage rec {
   pname = "pyseventeentrack";
-  version = "1.0.2";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "shaiu";
     repo = "pyseventeentrack";
     tag = "v${version}";
-    hash = "sha256-B/p+7wuXMtdOlIOySGQdtiiErcVD8DaVJPvSX4lPnos=";
+    hash = "sha256-XFn9yZbUrvERBQW1PumwtAPHhcyRX9L+JKxE/NZjZys=";
   };
 
   build-system = [ poetry-core ];
 
+  pythonRelaxDeps = [ "cryptography" ];
+
   dependencies = [
     aiohttp
     attrs
+    cryptography
     pytz
   ];
 
