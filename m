From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.asyauth: refactor
Date: Thu, 05 Sep 2024 20:32:34 +0000
Message-ID: <339903.patch.6e42fcd9833d@nixpkgs.nixlore.dev>
In-Reply-To: <339903@nixpkgs.nixlore.dev>
References: <339903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339903/commits/6e42fcd9833d83edda39d0ef48d471a9de557a59
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asyauth/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyauth/default.nix b/pkgs/development/python-modules/asyauth/default.nix
index 5a3d31e53fb5..56b1ad8712bc 100644
--- a/pkgs/development/python-modules/asyauth/default.nix
+++ b/pkgs/development/python-modules/asyauth/default.nix
@@ -6,13 +6,14 @@
   fetchPypi,
   minikerberos,
   pythonOlder,
+  setuptools,
   unicrypto,
 }:
 
 buildPythonPackage rec {
   pname = "asyauth";
   version = "0.0.21";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -21,7 +22,9 @@ buildPythonPackage rec {
     hash = "sha256-NMwQxfhij/LiW1EW3JjvxcpFUy8WPM0/kUej4C3YEOs=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     asn1crypto
     asysocks
     minikerberos
