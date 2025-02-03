From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poetry: 2.0.0 -> 2.0.1
Date: Mon, 03 Feb 2025 01:25:27 +0000
Message-ID: <378990.patch.7530f96ffae6@nixpkgs.nixlore.dev>
In-Reply-To: <378990@nixpkgs.nixlore.dev>
References: <378990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378990/commits/7530f96ffae61da4fdf68ae494d22606aa0d2ce9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-poetry/poetry/compare/refs/tags/2.0.0...2.0.1

Changelog: https://github.com/python-poetry/poetry/blob/refs/tags/2.0.1/CHANGELOG.md
---
 pkgs/by-name/po/poetry/package.nix   | 18 ++----------------
 pkgs/by-name/po/poetry/unwrapped.nix |  4 ++--
 2 files changed, 4 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/po/poetry/package.nix b/pkgs/by-name/po/poetry/package.nix
index 730fdbbc7140..117b24bcc87d 100644
--- a/pkgs/by-name/po/poetry/package.nix
+++ b/pkgs/by-name/po/poetry/package.nix
@@ -17,27 +17,13 @@ let
       # We keep the override around even when the versions match, as
       # it's likely to become relevant again after the next Poetry update.
       poetry-core = super.poetry-core.overridePythonAttrs (old: rec {
-        version = "2.0.0";
+        version = "2.0.1";
         src = fetchFromGitHub {
           owner = "python-poetry";
           repo = "poetry-core";
           tag = version;
-          hash = "sha256-3dmvFn2rxtR0SK8oiEHIVJhpJpX4Mm/6kZnIYNSDv90=";
+          hash = "sha256-X3HFvnjbQ8An856QwSsWm5bmzs9KuscPE9LaVebNfgk=";
         };
-        patches = [ ];
-        nativeCheckInputs =
-          old.nativeCheckInputs
-          ++ (with self; [
-            trove-classifiers
-          ]);
-        disabledTests = old.disabledTests ++ [
-          # relies on git
-          "test_package_with_include"
-          # Nix changes timestamp
-          "test_dist_info_date_time_default_value"
-          "test_sdist_members_mtime_default"
-          "test_sdist_mtime_zero"
-        ];
       });
     }
     // (plugins self);
diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
index f3146cea2e61..eaf89ada9a74 100644
--- a/pkgs/by-name/po/poetry/unwrapped.nix
+++ b/pkgs/by-name/po/poetry/unwrapped.nix
@@ -36,7 +36,7 @@
 
 buildPythonPackage rec {
   pname = "poetry";
-  version = "2.0.0";
+  version = "2.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -45,7 +45,7 @@ buildPythonPackage rec {
     owner = "python-poetry";
     repo = "poetry";
     tag = version;
-    hash = "sha256-r4TK4CKDfCeCW+Y1vUoS4ppXmn5xEvI1ZBVUHqFJLKo=";
+    hash = "sha256-RpAoADxZmH9hQSEjufLBoKJsxIc74RnRxZB3RVNk/iE=";
   };
 
   patches = [
