From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.forecast-solar: remove backports-zoneinfo
Date: Fri, 09 Aug 2024 14:00:41 +0000
Message-ID: <333460.patch.01c11fc24fd9@nixpkgs.nixlore.dev>
In-Reply-To: <333460@nixpkgs.nixlore.dev>
References: <333460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333460/commits/01c11fc24fd96b9bb13402f48d50fb85f793ea41
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/forecast-solar/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/forecast-solar/default.nix b/pkgs/development/python-modules/forecast-solar/default.nix
index 8543662edbd7..8a955b514440 100644
--- a/pkgs/development/python-modules/forecast-solar/default.nix
+++ b/pkgs/development/python-modules/forecast-solar/default.nix
@@ -6,7 +6,6 @@
   pythonOlder,
   aiodns,
   aiohttp,
-  backports-zoneinfo,
   pytestCheckHook,
 }:
 
@@ -15,6 +14,8 @@ buildPythonPackage rec {
   version = "3.1.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.11";
+
   src = fetchFromGitHub {
     owner = "home-assistant-libs";
     repo = "forecast_solar";
@@ -29,7 +30,7 @@ buildPythonPackage rec {
   dependencies = [
     aiodns
     aiohttp
-  ] ++ lib.optionals (pythonOlder "3.9") [ backports-zoneinfo ];
+  ];
 
   pythonImportsCheck = [ "forecast_solar" ];
 
