From: "Stephen Huan" <stephen03.huan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.optax: use pyproject
Date: Mon, 01 Apr 2024 09:52:18 +0000
Message-ID: <300652.patch.b07c7d729a80@nixpkgs.nixlore.dev>
In-Reply-To: <300652@nixpkgs.nixlore.dev>
References: <300652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300652/commits/b07c7d729a805d9408bc5da1518e10be40d8cdc1
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optax/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/optax/default.nix b/pkgs/development/python-modules/optax/default.nix
index dd36a90864f2..dd2376246d66 100644
--- a/pkgs/development/python-modules/optax/default.nix
+++ b/pkgs/development/python-modules/optax/default.nix
@@ -3,6 +3,7 @@
 , buildPythonPackage
 , chex
 , fetchFromGitHub
+, flit-core
 , jaxlib
 , numpy
 , callPackage
@@ -12,7 +13,7 @@
 buildPythonPackage rec {
   pname = "optax";
   version = "0.2.1";
-  format = "setuptools";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
@@ -28,6 +29,10 @@ buildPythonPackage rec {
     "testsout"
   ];
 
+  nativeBuildInputs = [
+    flit-core
+  ];
+
   buildInputs = [
     jaxlib
   ];
