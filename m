From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python312Packages.gast: 0.5.3 -> 0.6.0
Date: Thu, 08 Aug 2024 10:43:50 +0000
Message-ID: <333208.patch.20ba6d165ed5@nixpkgs.nixlore.dev>
In-Reply-To: <333208@nixpkgs.nixlore.dev>
References: <333208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333208/commits/20ba6d165ed587d229aee9b7324d362704dffa04
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/serge-sans-paille/gast/compare/0.5.3...0.6.0
---
 pkgs/development/python-modules/gast/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gast/default.nix b/pkgs/development/python-modules/gast/default.nix
index 75206d17ef88..d62c2bc4cd41 100644
--- a/pkgs/development/python-modules/gast/default.nix
+++ b/pkgs/development/python-modules/gast/default.nix
@@ -5,12 +5,13 @@
   fetchFromGitHub,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "gast";
-  version = "0.5.3";
-  format = "setuptools";
+  version = "0.6.0";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -18,9 +19,11 @@ buildPythonPackage rec {
     owner = "serge-sans-paille";
     repo = "gast";
     rev = "refs/tags/${version}";
-    hash = "sha256-0y2bHT7YEfTvDxTm6yLl3GmnPUYEieoGEnwkzfA6mOg=";
+    hash = "sha256-zrbxW8qWhCY6tObP+/WDReoCnlCpMEzQucX2inpRTL4=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [
     astunparse
     pytestCheckHook
