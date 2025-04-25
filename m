From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.renault-api: 0.2.10 -> 0.3.0
Date: Fri, 25 Apr 2025 15:47:44 +0000
Message-ID: <401791.patch.5dee783824ee@nixpkgs.nixlore.dev>
In-Reply-To: <401791@nixpkgs.nixlore.dev>
References: <401791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401791/commits/5dee783824ee42f66b189b9a0a8c49c98deb34c1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/hacf-fr/renault-api/releases/tag/v0.3.0
---
 pkgs/development/python-modules/renault-api/default.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/renault-api/default.nix b/pkgs/development/python-modules/renault-api/default.nix
index 1dfea81f95cd..6f5925d4a237 100644
--- a/pkgs/development/python-modules/renault-api/default.nix
+++ b/pkgs/development/python-modules/renault-api/default.nix
@@ -10,25 +10,23 @@
   marshmallow-dataclass,
   poetry-core,
   pyjwt,
-  pythonOlder,
   pytest-asyncio,
   pytestCheckHook,
+  syrupy,
   tabulate,
   typeguard,
 }:
 
 buildPythonPackage rec {
   pname = "renault-api";
-  version = "0.2.10";
+  version = "0.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "hacf-fr";
     repo = "renault-api";
     tag = "v${version}";
-    hash = "sha256-d+1H4hu8Mqj2oKrS5C1QnoIJePlQdBKLCHTfcNcZBWI=";
+    hash = "sha256-K3wVzTheW7eFSnaDUqWeLbNQZPmKEU1XP7FiiwlRRZg=";
   };
 
   build-system = [ poetry-core ];
@@ -52,6 +50,7 @@ buildPythonPackage rec {
     aioresponses
     pytest-asyncio
     pytestCheckHook
+    syrupy
     typeguard
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
