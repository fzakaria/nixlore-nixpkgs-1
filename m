From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.optimum: update dependencies
Date: Sat, 22 Feb 2025 11:57:33 +0000
Message-ID: <384222.patch.df0d46c2c768@nixpkgs.nixlore.dev>
In-Reply-To: <384222@nixpkgs.nixlore.dev>
References: <384222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384222/commits/df0d46c2c768478ca6f616b5a8d94a78e37d0318
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optimum/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/optimum/default.nix b/pkgs/development/python-modules/optimum/default.nix
index 7238e689b6d3..43925f8ee7ab 100644
--- a/pkgs/development/python-modules/optimum/default.nix
+++ b/pkgs/development/python-modules/optimum/default.nix
@@ -8,12 +8,10 @@
   setuptools,
 
   # dependencies
-  coloredlogs,
   datasets,
   huggingface-hub,
   numpy,
   packaging,
-  sympy,
   torch,
   transformers,
 
@@ -34,7 +32,7 @@ buildPythonPackage rec {
   version = "1.24.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "huggingface";
@@ -48,12 +46,9 @@ buildPythonPackage rec {
   pythonRelaxDeps = [ "transformers" ];
 
   dependencies = [
-    coloredlogs
-    datasets
     huggingface-hub
     numpy
     packaging
-    sympy
     torch
     transformers
   ] ++ transformers.optional-dependencies.sentencepiece;
