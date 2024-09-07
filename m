From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] python312Packages.pyjwt: test oauthlib in passthru
Date: Sat, 07 Sep 2024 11:50:18 +0000
Message-ID: <340294.patch.92134fa6c741@nixpkgs.nixlore.dev>
In-Reply-To: <340294@nixpkgs.nixlore.dev>
References: <340294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340294/commits/92134fa6c7417a28b326c4feb8d49988dc3929d9
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyjwt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyjwt/default.nix b/pkgs/development/python-modules/pyjwt/default.nix
index 2dee3c550a12..daffbcb6d70c 100644
--- a/pkgs/development/python-modules/pyjwt/default.nix
+++ b/pkgs/development/python-modules/pyjwt/default.nix
@@ -9,6 +9,7 @@
   sphinxHook,
   sphinx-rtd-theme,
   zope-interface,
+  oauthlib,
 }:
 
 buildPythonPackage rec {
@@ -49,6 +50,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "jwt" ];
 
+  passthru.tests = {
+    inherit oauthlib;
+  };
+
   meta = with lib; {
     changelog = "https://github.com/jpadilla/pyjwt/blob/${version}/CHANGELOG.rst";
     description = "JSON Web Token implementation in Python";
