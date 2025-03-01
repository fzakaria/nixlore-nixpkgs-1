From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mwxml: 0.3.4 -> 0.3.5
Date: Sat, 01 Mar 2025 14:10:06 +0000
Message-ID: <386107.patch.6ba2372288b7@nixpkgs.nixlore.dev>
In-Reply-To: <386107@nixpkgs.nixlore.dev>
References: <386107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386107/commits/6ba2372288b707f2020de754b1e5a988af2da8f5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 875148c924abaa7a4e84c08a5e21922f0b4e8c25)
---
 pkgs/development/python-modules/mwxml/default.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/mwxml/default.nix b/pkgs/development/python-modules/mwxml/default.nix
index 7b24ef4c8bb4..615ddbd0a42b 100644
--- a/pkgs/development/python-modules/mwxml/default.nix
+++ b/pkgs/development/python-modules/mwxml/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  fetchpatch2,
   jsonschema,
   mwcli,
   mwtypes,
@@ -12,23 +11,14 @@
 
 buildPythonPackage rec {
   pname = "mwxml";
-  version = "0.3.4";
+  version = "0.3.5";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ejf3RfdwcEp0Ge+96dORuHS5Bx28GSs7H4HD1LUnde4=";
+    hash = "sha256-K/5c6BfX2Jo/jcKhCa3hCQ8PtWzqSFZ8xFqe1R/CSEs=";
   };
 
-  patches = [
-    # https://github.com/mediawiki-utilities/python-mwxml/pull/21
-    (fetchpatch2 {
-      name = "nose-to-pytest.patch";
-      url = "https://github.com/mediawiki-utilities/python-mwxml/compare/2b477be6aa9794064d03b5be38c7759d1570488b...71bbfd2b309e0720a34a4e783b71169aebc571ef.patch";
-      hash = "sha256-4XxNvda1Dj+kFbD9t9gzucrMjdfXcoqYlvecXO2B2R0=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
