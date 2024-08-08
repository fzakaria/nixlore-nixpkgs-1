From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pylitterbot: 2023.5.1 -> 2023.5.1
Date: Thu, 08 Aug 2024 06:35:42 +0000
Message-ID: <333168.patch.dd34f4762385@nixpkgs.nixlore.dev>
In-Reply-To: <333168@nixpkgs.nixlore.dev>
References: <333168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333168/commits/dd34f4762385ec5d6f8d8a29a6584c96743d2b85
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/natekspencer/pylitterbot/compare/refs/tags/v2023.5.1...v2023.5.1

Changelog: https://github.com/natekspencer/pylitterbot/releases/tag/v2023.5.1
---
 .../development/python-modules/pylitterbot/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pylitterbot/default.nix b/pkgs/development/python-modules/pylitterbot/default.nix
index dcd863d08bfc..ecd60bb6907f 100644
--- a/pkgs/development/python-modules/pylitterbot/default.nix
+++ b/pkgs/development/python-modules/pylitterbot/default.nix
@@ -3,29 +3,30 @@
   aiohttp,
   aioresponses,
   buildPythonPackage,
+  deepdiff,
   fetchFromGitHub,
   poetry-core,
   poetry-dynamic-versioning,
+  pycognito,
   pyjwt,
   pytest-aiohttp,
   pytest-freezegun,
   pytestCheckHook,
   pythonOlder,
-  deepdiff,
 }:
 
 buildPythonPackage rec {
   pname = "pylitterbot";
-  version = "2023.5.0";
+  version = "2023.5.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "natekspencer";
     repo = "pylitterbot";
     rev = "refs/tags/v${version}";
-    hash = "sha256-MSQdX2PKQohmPGqtRZnUmCCVgKgaf4+cHAUItiPv7pY=";
+    hash = "sha256-Mpqa7pMxnFdSL1KGTUbgjh1zd8bAcoyzgxRZZ4SGfYc=";
   };
 
   pythonRelaxDeps = [ "deepdiff" ];
@@ -38,6 +39,7 @@ buildPythonPackage rec {
   dependencies = [
     aiohttp
     deepdiff
+    pycognito
     pyjwt
   ];
 
