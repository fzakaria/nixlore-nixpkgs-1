From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pyjwt: test oauthlib in passthru
Date: Thu, 29 Aug 2024 11:55:39 +0000
Message-ID: <338168.patch.92134fa6c741@nixpkgs.nixlore.dev>
In-Reply-To: <338168@nixpkgs.nixlore.dev>
References: <338168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338168/commits/92134fa6c7417a28b326c4feb8d49988dc3929d9
X-GitHub-Login: mweinelt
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
