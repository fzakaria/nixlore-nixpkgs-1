From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] humanbound: 2.16.0 -> 2.17.0
Date: Fri, 11 Dec 2026 15:52:49 +0000
Message-ID: <600860.patch.fdf570e950c3@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/fdf570e950c32402b0bcd1569b053c6d044c06ef
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/humanbound/humanbound/blob/refs/tags/v2.17.0/CHANGELOG.md
---
 .../python-modules/humanbound/default.nix          | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/humanbound/default.nix b/pkgs/development/python-modules/humanbound/default.nix
index d79c19addfac..83cc0fbb98d2 100644
--- a/pkgs/development/python-modules/humanbound/default.nix
+++ b/pkgs/development/python-modules/humanbound/default.nix
@@ -1,6 +1,11 @@
 {
   lib,
   anthropic,
+  azure-identity,
+  azure-keyvault-secrets,
+  azure-mgmt-authorization,
+  azure-mgmt-resource,
+  azure-monitor-query,
   buildPythonPackage,
   certifi,
   click,
@@ -31,19 +36,24 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "humanbound";
-  version = "2.16.0";
+  version = "2.17.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "humanbound";
     repo = "humanbound";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mBqkuXRw9eS4+tB4KUd+OazaE/9OTV4xydfiWUWOZAg=";
+    hash = "sha256-NmuzWseLzKXpfOS+gsbibOU7f/XSNlq5M7FYY/jzyWw=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
+    azure-identity
+    azure-mgmt-resource
+    azure-mgmt-authorization
+    azure-monitor-query
+    azure-keyvault-secrets
     certifi
     click
     httpx
