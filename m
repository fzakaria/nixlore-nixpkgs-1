From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python312Packages.pyblu: 1.0.4 -> 1.0.4
Date: Fri, 18 Oct 2024 15:21:18 +0000
Message-ID: <349556.patch.bd63b5fef27f@nixpkgs.nixlore.dev>
In-Reply-To: <349556@nixpkgs.nixlore.dev>
References: <349556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349556/commits/bd63b5fef27fe82cd6cd4d8b120d7e0681d19389
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/LouisChrist/pyblu/releases/tag/v1.0.4
---
 pkgs/development/python-modules/pyblu/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyblu/default.nix b/pkgs/development/python-modules/pyblu/default.nix
index 867ca8ba31cb..c149661969ea 100644
--- a/pkgs/development/python-modules/pyblu/default.nix
+++ b/pkgs/development/python-modules/pyblu/default.nix
@@ -12,16 +12,18 @@
 
 buildPythonPackage rec {
   pname = "pyblu";
-  version = "1.0.3";
+  version = "1.0.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LouisChrist";
     repo = "pyblu";
     rev = "refs/tags/v${version}";
-    hash = "sha256-1H7TqFPVstB+nCYwWOT8E2HcmkLQx9pekBq2WIAf8DQ=";
+    hash = "sha256-BDuptBC72XG+q/5MlbPMjYDIhWKg4gfEo2pLOflwQaM=";
   };
 
+  pythonRelaxDeps = [ "aiohttp" ];
+
   build-system = [ poetry-core ];
 
   dependencies = [
