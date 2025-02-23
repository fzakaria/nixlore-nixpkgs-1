From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.shiny: fix tests
Date: Sun, 23 Feb 2025 04:28:27 +0000
Message-ID: <384436.patch.8a56b248d9cc@nixpkgs.nixlore.dev>
In-Reply-To: <384436@nixpkgs.nixlore.dev>
References: <384436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384436/commits/8a56b248d9cc34d8846854eae8fcb1a53b8e35ef
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shiny/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/shiny/default.nix b/pkgs/development/python-modules/shiny/default.nix
index 07d667fcc20d..2319e727d095 100644
--- a/pkgs/development/python-modules/shiny/default.nix
+++ b/pkgs/development/python-modules/shiny/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   setuptools,
   setuptools-scm,
 
@@ -53,6 +54,14 @@ buildPythonPackage rec {
     hash = "sha256-8bo2RHuIP7X7EaOlHd+2m4XU287owchAwiqPnpjKFjI=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "fix-narwhals-test.patch";
+      url = "https://github.com/posit-dev/py-shiny/commit/184a9ebd81ff730439513f343576a68f8c1f6eb9.patch";
+      hash = "sha256-DsGnuHQXODzGwpe8ZUHeXGzRFxxduwxCRk82RJaYZg0=";
+    })
+  ];
+
   build-system = [
     setuptools
     setuptools-scm
