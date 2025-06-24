From: "Hugo McNally" <hugo.mcnally@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fusesoc: remove unnecessary requirements
Date: Tue, 24 Jun 2025 15:53:26 +0000
Message-ID: <419605.patch.235406fc2fd0@nixpkgs.nixlore.dev>
In-Reply-To: <419605@nixpkgs.nixlore.dev>
References: <419605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419605/commits/235406fc2fd0b0c07afcd3303f4277355c937956
X-GitHub-Login: HU90m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Users may not be intending to use iverilog or verilator,
so shouldn't be required to have it installed.
---
 pkgs/tools/package-management/fusesoc/default.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/tools/package-management/fusesoc/default.nix b/pkgs/tools/package-management/fusesoc/default.nix
index ccadb2a71a1f..58d09ceb1e4a 100644
--- a/pkgs/tools/package-management/fusesoc/default.nix
+++ b/pkgs/tools/package-management/fusesoc/default.nix
@@ -2,9 +2,6 @@
   buildPythonPackage,
   fetchPypi,
   lib,
-  iverilog,
-  verilator,
-  gnumake,
   edalize,
   fastjsonschema,
   pyparsing,
@@ -35,16 +32,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "fusesoc" ];
 
-  makeWrapperArgs = [
-    "--suffix PATH : ${
-      lib.makeBinPath [
-        iverilog
-        verilator
-        gnumake
-      ]
-    }"
-  ];
-
   meta = with lib; {
     homepage = "https://github.com/olofk/fusesoc";
     description = "Package manager and build tools for HDL code";
