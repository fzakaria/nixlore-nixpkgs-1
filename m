From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] python3Packages.gruut: use the locale specification from buildPythonPackage
Date: Thu, 20 Feb 2025 22:07:26 +0000
Message-ID: <383766.patch.2019f449a415@nixpkgs.nixlore.dev>
In-Reply-To: <383766@nixpkgs.nixlore.dev>
References: <383766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383766/commits/2019f449a415430b79ea9182cfa0da112d84fb69
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove glibcLocale from nativeCheckInputs,
without which the package still builds.
---
 pkgs/development/python-modules/gruut/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/python-modules/gruut/default.nix b/pkgs/development/python-modules/gruut/default.nix
index ce857f574982..052cc3c69cf0 100644
--- a/pkgs/development/python-modules/gruut/default.nix
+++ b/pkgs/development/python-modules/gruut/default.nix
@@ -22,7 +22,6 @@
   rapidfuzz,
 
   # checks
-  glibcLocales,
   pytestCheckHook,
 }:
 
@@ -91,7 +90,6 @@ buildPythonPackage rec {
     ]);
 
   nativeCheckInputs = [
-    glibcLocales
     pytestCheckHook
   ] ++ lib.flatten (lib.attrValues optional-dependencies);
 
@@ -104,10 +102,6 @@ buildPythonPackage rec {
     "test_ar"
   ];
 
-  preCheck = ''
-    export LC_ALL=en_US.utf-8
-  '';
-
   pythonImportsCheck = [ "gruut" ];
 
   meta = with lib; {
