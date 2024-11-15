From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pydanfossair: refactor
Date: Fri, 15 Nov 2024 10:02:19 +0000
Message-ID: <356124.patch.4c268bad305e@nixpkgs.nixlore.dev>
In-Reply-To: <356124@nixpkgs.nixlore.dev>
References: <356124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356124/commits/4c268bad305eb12a8fb2bc22f44d909cbbebf229
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydanfossair/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydanfossair/default.nix b/pkgs/development/python-modules/pydanfossair/default.nix
index 6afcbeac8ed4..00c600d305cf 100644
--- a/pkgs/development/python-modules/pydanfossair/default.nix
+++ b/pkgs/development/python-modules/pydanfossair/default.nix
@@ -2,27 +2,32 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pydanfossair";
   version = "0.3.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JonasPed";
     repo = "pydanfoss-air";
-    rev = "v${version}";
+    rev = "refs/tags/v${version}";
     hash = "sha256-ZTairxQbvijNiSomDoeZtmL/Hn3ce1Z5TEOf+0C8cYg=";
   };
 
+  build-system = [ setuptools ];
+
   # Project has no tests
   doCheck = false;
+
   pythonImportsCheck = [ "pydanfossair" ];
 
   meta = with lib; {
     description = "Python interface for Danfoss Air HRV systems";
     homepage = "https://github.com/JonasPed/pydanfoss-air";
+    changelog = "https://github.com/JonasPed/pydanfoss-air/releases/tag/v${version}";
     license = with licenses; [ asl20 ];
     maintainers = with maintainers; [ fab ];
   };
