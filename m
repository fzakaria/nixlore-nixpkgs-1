From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.maison: refactor
Date: Mon, 19 Aug 2024 14:55:04 +0000
Message-ID: <335837.patch.3ac5aaba8030@nixpkgs.nixlore.dev>
In-Reply-To: <335837@nixpkgs.nixlore.dev>
References: <335837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335837/commits/3ac5aaba8030f15b73de6de002a5d47d3414be30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- update disabled
- remove pydantic
---
 pkgs/development/python-modules/maison/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/maison/default.nix b/pkgs/development/python-modules/maison/default.nix
index 09b82d9750f2..d0767133a153 100644
--- a/pkgs/development/python-modules/maison/default.nix
+++ b/pkgs/development/python-modules/maison/default.nix
@@ -4,7 +4,6 @@
   click,
   fetchFromGitHub,
   poetry-core,
-  pydantic,
   pytestCheckHook,
   pythonOlder,
   toml,
@@ -15,7 +14,7 @@ buildPythonPackage rec {
   version = "2.0.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "dbatten5";
@@ -24,15 +23,10 @@ buildPythonPackage rec {
     hash = "sha256-1hsnSYDoCO5swWm3B4R5eXs0Mn4s8arlCQKfsS1OWRk=";
   };
 
-  pythonRelaxDeps = [ "pydantic" ];
-
-  nativeBuildInputs = [
-    poetry-core
-  ];
+  build-system = [ poetry-core ];
 
   propagatedBuildInputs = [
     click
-    pydantic
     toml
   ];
 
