From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python313Packages.authlib: fix tests with httpx 0.28.0
Date: Mon, 27 Jan 2025 09:03:43 +0000
Message-ID: <377253.patch.667209752aa3@nixpkgs.nixlore.dev>
In-Reply-To: <377253@nixpkgs.nixlore.dev>
References: <377253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377253/commits/667209752aa3eceff0200da72748a524ae1f8678
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/authlib/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/authlib/default.nix b/pkgs/development/python-modules/authlib/default.nix
index 7ba63732046c..0ebf099404d2 100644
--- a/pkgs/development/python-modules/authlib/default.nix
+++ b/pkgs/development/python-modules/authlib/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  cacert,
   cachelib,
   cryptography,
   fetchFromGitHub,
@@ -50,6 +51,11 @@ buildPythonPackage rec {
     werkzeug
   ];
 
+  preCheck = ''
+    # httpx 0.28.0+ requires SSL_CERT_FILE or SSL_CERT_DIR
+    export SSL_CERT_FILE=${cacert}/etc/ssl/certs/ca-bundle.crt
+  '';
+
   pythonImportsCheck = [ "authlib" ];
 
   disabledTestPaths = [
