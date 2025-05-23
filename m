From: "Nathan Mills" <38995150+Quipyowert2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.lizard: Add missing dependencies
Date: Fri, 23 May 2025 11:51:58 +0000
Message-ID: <410129.patch.9fee9af5939d@nixpkgs.nixlore.dev>
In-Reply-To: <410129@nixpkgs.nixlore.dev>
References: <410129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410129/commits/9fee9af5939d07ca5820eef4aaed1f9a4a3721f8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_gitignore_filter was failing because get_all_source_files was failing to import pathspec, causing the mock .gitignore file to be ignored.

(cherry picked from commit 395b6df1b90714f976dc3ad53b6fad906a1421e4)
---
 pkgs/development/python-modules/lizard/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/lizard/default.nix b/pkgs/development/python-modules/lizard/default.nix
index 57f52013eb09..c22effdc56ea 100644
--- a/pkgs/development/python-modules/lizard/default.nix
+++ b/pkgs/development/python-modules/lizard/default.nix
@@ -6,6 +6,8 @@
   pytestCheckHook,
   mock,
   jinja2,
+  pygments, # for Erlang support
+  pathspec, # for .gitignore support
 }:
 
 buildPythonPackage rec {
@@ -21,7 +23,11 @@ buildPythonPackage rec {
     hash = "sha256-yXiRbC85IeeNR8rWSqLTQD9qy2CzAhlDD7YeTm5Vj9c=";
   };
 
-  propagatedBuildInputs = [ jinja2 ];
+  propagatedBuildInputs = [
+    jinja2
+    pygments
+    pathspec
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
