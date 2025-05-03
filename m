From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.yfinance: 0.2.56 -> 0.2.58
Date: Sat, 03 May 2025 13:12:22 +0000
Message-ID: <403917.patch.f9636e3e043e@nixpkgs.nixlore.dev>
In-Reply-To: <403917@nixpkgs.nixlore.dev>
References: <403917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403917/commits/f9636e3e043e94b1279801c74e5d36b928061e64
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ranaroussi/yfinance/blob/0.2.58/CHANGELOG.rst
---
 pkgs/development/python-modules/yfinance/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/yfinance/default.nix b/pkgs/development/python-modules/yfinance/default.nix
index 375a1c0141ba..5b18d6897da1 100644
--- a/pkgs/development/python-modules/yfinance/default.nix
+++ b/pkgs/development/python-modules/yfinance/default.nix
@@ -3,6 +3,7 @@
   beautifulsoup4,
   buildPythonPackage,
   cryptography,
+  curl-cffi,
   fetchFromGitHub,
   frozendict,
   html5lib,
@@ -12,7 +13,6 @@
   pandas,
   peewee,
   platformdirs,
-  pythonOlder,
   pytz,
   requests-cache,
   requests-ratelimiter,
@@ -23,16 +23,14 @@
 
 buildPythonPackage rec {
   pname = "yfinance";
-  version = "0.2.56";
+  version = "0.2.58";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "ranaroussi";
     repo = "yfinance";
     tag = version;
-    hash = "sha256-Y+tFlkBn+MJxmohbP9bRxPXC4OTt3GvTpozguOZJ5EQ=";
+    hash = "sha256-Xndky4sMVn0sPH4CFdLuwcfhPzMXtH4rdakQdve3RK0=";
   };
 
   build-system = [ setuptools ];
@@ -40,6 +38,7 @@ buildPythonPackage rec {
   dependencies = [
     beautifulsoup4
     cryptography
+    curl-cffi
     frozendict
     html5lib
     lxml
