From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.findimports: refactor
Date: Tue, 15 Oct 2024 19:31:06 +0000
Message-ID: <348865.patch.a62f2a980ba5@nixpkgs.nixlore.dev>
In-Reply-To: <348865@nixpkgs.nixlore.dev>
References: <348865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348865/commits/a62f2a980ba545bd84c24bfa7371bedb24bb2715
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/findimports/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/findimports/default.nix b/pkgs/development/python-modules/findimports/default.nix
index 24b224a26888..7a03e9aeea71 100644
--- a/pkgs/development/python-modules/findimports/default.nix
+++ b/pkgs/development/python-modules/findimports/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     hash = "sha256-0HD5n9kxlXB86w8zkti6MkVZxEgGRrXzM6f+g0H/jrs=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   pythonImportsCheck = [ "findimports" ];
 
@@ -36,7 +36,6 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Module for the analysis of Python import statements";
-    mainProgram = "findimports";
     homepage = "https://github.com/mgedmin/findimports";
     changelog = "https://github.com/mgedmin/findimports/blob/${version}/CHANGES.rst";
     license = with licenses; [
@@ -44,5 +43,6 @@ buildPythonPackage rec {
       gpl3Only
     ];
     maintainers = with maintainers; [ fab ];
+    mainProgram = "findimports";
   };
 }
