From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mkdocs: fix cross build
Date: Tue, 15 Apr 2025 13:32:08 +0000
Message-ID: <398862.patch.438fd26b7fd7@nixpkgs.nixlore.dev>
In-Reply-To: <398862@nixpkgs.nixlore.dev>
References: <398862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398862/commits/438fd26b7fd7a901bdb9cafd7bcb5dd4ae05aced
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptools is required unconditionally as tool.hatch.build.hooks.custom
---
 pkgs/development/python-modules/mkdocs/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs/default.nix b/pkgs/development/python-modules/mkdocs/default.nix
index 58b92815d1c7..2a2a49fd9b91 100644
--- a/pkgs/development/python-modules/mkdocs/default.nix
+++ b/pkgs/development/python-modules/mkdocs/default.nix
@@ -48,7 +48,11 @@ buildPythonPackage rec {
     hash = "sha256-JQSOgV12iYE6FubxdoJpWy9EHKFxyKoxrm/7arCn9Ak=";
   };
 
-  build-system = [ hatchling ];
+  build-system = [
+    hatchling
+    # babel, setuptools required as "build hooks"
+    babel
+  ] ++ lib.optionals (pythonAtLeast "3.12") [ setuptools ];
 
   dependencies = [
     click
@@ -67,7 +71,7 @@ buildPythonPackage rec {
   ] ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
 
   optional-dependencies = {
-    i18n = [ babel ] ++ lib.optionals (pythonAtLeast "3.12") [ setuptools ];
+    i18n = [ babel ];
   };
 
   nativeCheckInputs = [
