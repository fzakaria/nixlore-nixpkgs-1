From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.odp-amsterdam: update disabled
Date: Wed, 22 Nov 2023 06:17:34 +0000
Message-ID: <269120.patch.d8dda06d7da2@nixpkgs.nixlore.dev>
In-Reply-To: <269120@nixpkgs.nixlore.dev>
References: <269120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269120/commits/d8dda06d7da294d33705c552063baad86135042b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- adjust inputs
---
 pkgs/development/python-modules/odp-amsterdam/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/odp-amsterdam/default.nix b/pkgs/development/python-modules/odp-amsterdam/default.nix
index 600db93a8ef0..7beb139c508f 100644
--- a/pkgs/development/python-modules/odp-amsterdam/default.nix
+++ b/pkgs/development/python-modules/odp-amsterdam/default.nix
@@ -8,14 +8,15 @@
 , pytest-asyncio
 , pytestCheckHook
 , pytz
+, yarl
 }:
 
 buildPythonPackage rec {
   pname = "odp-amsterdam";
   version = "6.0.0";
-  format = "pyproject";
+  pyproject = true;
 
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "klaasnicolaas";
@@ -37,6 +38,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     aiohttp
     pytz
+    yarl
   ];
 
   nativeCheckInputs = [
