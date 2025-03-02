From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/61] python313Packages.nhc: 0.3.9 -> 0.4.10
Date: Sun, 02 Mar 2025 20:03:51 +0000
Message-ID: <386461.patch.8c031f54bcf6@nixpkgs.nixlore.dev>
In-Reply-To: <386461@nixpkgs.nixlore.dev>
References: <386461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386461/commits/8c031f54bcf69efe04c0fd226a65f5be2e184ba9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vandeurenglenn/nhc/compare/refs/tags/v0.3.9...v0.4.10

Changelog: https://github.com/vandeurenglenn/nhc/blob/v0.4.10/CHANGELOG.md
---
 pkgs/development/python-modules/nhc/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/nhc/default.nix b/pkgs/development/python-modules/nhc/default.nix
index 6fa33ef431a2..b423f09080c2 100644
--- a/pkgs/development/python-modules/nhc/default.nix
+++ b/pkgs/development/python-modules/nhc/default.nix
@@ -2,28 +2,23 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
-  nclib,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "nhc";
-  version = "0.3.9";
+  version = "0.4.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vandeurenglenn";
     repo = "nhc";
     tag = "v${version}";
-    hash = "sha256-OoWRAELy6w+LVfhBJyKReQUYD/yr4POFH+ScOgp3xyU=";
+    hash = "sha256-oweR7SX8ltL49JJJK3yRNnXL952kEbcLVnmIYXRcLUA=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [
-    nclib
-  ];
-
   pythonImportsCheck = [ "nhc" ];
 
   # upstream has no test
