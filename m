From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python313Packages.snowplow-tracker: 1.0.4 -> 1.1.0
Date: Mon, 24 Feb 2025 03:26:51 +0000
Message-ID: <384667.patch.ce19147884ea@nixpkgs.nixlore.dev>
In-Reply-To: <384667@nixpkgs.nixlore.dev>
References: <384667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384667/commits/ce19147884ea147cc8e11910f4db9fc4751526be
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/snowplow/snowplow-python-tracker/compare/refs/tags/1.0.4...1.1.0

Changelog: https://github.com/snowplow/snowplow-python-tracker/blob/1.1.0/CHANGES.txt
---
 .../python-modules/snowplow-tracker/default.nix           | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/snowplow-tracker/default.nix b/pkgs/development/python-modules/snowplow-tracker/default.nix
index 4986676b96e6..bf4b0d82b0ce 100644
--- a/pkgs/development/python-modules/snowplow-tracker/default.nix
+++ b/pkgs/development/python-modules/snowplow-tracker/default.nix
@@ -7,27 +7,25 @@
   pytestCheckHook,
   requests,
   setuptools,
-  types-requests,
   typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "snowplow-tracker";
-  version = "1.0.4";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "snowplow";
     repo = "snowplow-python-tracker";
     tag = version;
-    hash = "sha256-JYAmVW/+MK0XadF/Mjm3YX+ruSF/SBg0B7IMFz/G+X0=";
+    hash = "sha256-GfKMoMUUOxiUcUVdDc6YGgO+CVRvFjDtqQU/FrTO41U=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     requests
-    types-requests
     typing-extensions
   ];
 
@@ -40,7 +38,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/snowplow/snowplow-python-tracker/releases/tag/${src.tag}";
+    changelog = "https://github.com/snowplow/snowplow-python-tracker/blob/${src.tag}/CHANGES.txt";
     description = "Add analytics to your Python and Django apps, webapps and games";
     homepage = "https://github.com/snowplow/snowplow-python-tracker";
     license = lib.licenses.asl20;
