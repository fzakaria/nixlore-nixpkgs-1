From: "Hugo Herter" <git@hugoherter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.llama-parse: fix missing deps
Date: Thu, 15 May 2025 18:24:04 +0000
Message-ID: <407418.patch.56fc64a3989e@nixpkgs.nixlore.dev>
In-Reply-To: <407418@nixpkgs.nixlore.dev>
References: <407418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407418/commits/56fc64a3989ed6d82ccd62e5022475ccd89b968a
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package `llama-parse` did not build without
the dependency `llama-cloud-services`.

Solves https://github.com/NixOS/nixpkgs/issues/405231
---
 pkgs/development/python-modules/llama-parse/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-parse/default.nix b/pkgs/development/python-modules/llama-parse/default.nix
index 31e4f3cb0e6c..333ccf577131 100644
--- a/pkgs/development/python-modules/llama-parse/default.nix
+++ b/pkgs/development/python-modules/llama-parse/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  llama-index-core,
+  llama-cloud-services,
   poetry-core,
   pythonOlder,
 }:
@@ -22,7 +22,9 @@ buildPythonPackage rec {
 
   build-system = [ poetry-core ];
 
-  dependencies = [ llama-index-core ];
+  dependencies = [
+    llama-cloud-services
+  ];
 
   pythonImportsCheck = [ "llama_parse" ];
 
