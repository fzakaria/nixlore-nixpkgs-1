From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] simp_le: pin josepy to version 1.15.0
Date: Sun, 23 Feb 2025 03:38:01 +0000
Message-ID: <384420.patch.e90dcee51548@nixpkgs.nixlore.dev>
In-Reply-To: <384420@nixpkgs.nixlore.dev>
References: <384420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384420/commits/e90dcee515484449d2f6b85a61c2568cd41cd888
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/simp_le/package.nix | 28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/simp_le/package.nix b/pkgs/by-name/si/simp_le/package.nix
index 9b6cd8fe5c9c..e058637aea72 100644
--- a/pkgs/by-name/si/simp_le/package.nix
+++ b/pkgs/by-name/si/simp_le/package.nix
@@ -1,11 +1,33 @@
 {
   lib,
-  python3Packages,
+  python3,
+  fetchFromGitHub,
   fetchPypi,
   bash,
 }:
 
-python3Packages.buildPythonApplication rec {
+let
+  python = python3.override {
+    self = python;
+    packageOverrides = self: super: {
+      # acme doesn't support josepy v2
+      josepy = super.josepy.overridePythonAttrs (old: rec {
+        version = "1.15.0";
+        src = fetchFromGitHub {
+          owner = "certbot";
+          repo = "josepy";
+          tag = "v${version}";
+          hash = "sha256-fK4JHDP9eKZf2WO+CqRdEjGwJg/WNLvoxiVrb5xQxRc=";
+        };
+        dependencies = with self; [
+          pyopenssl
+          cryptography
+        ];
+      });
+    };
+  };
+in
+python.pkgs.buildPythonApplication rec {
   pname = "simp_le-client";
   version = "0.20.0";
   pyproject = true;
@@ -23,7 +45,7 @@ python3Packages.buildPythonApplication rec {
   '';
 
   # both setuptools-scm and mock are runtime dependencies
-  dependencies = with python3Packages; [
+  dependencies = with python.pkgs; [
     acme
     cryptography
     setuptools-scm
