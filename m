From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.web: fix build
Date: Mon, 03 Mar 2025 01:19:23 +0000
Message-ID: <386540.patch.9842ae7e940f@nixpkgs.nixlore.dev>
In-Reply-To: <386540@nixpkgs.nixlore.dev>
References: <386540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386540/commits/9842ae7e940fc6485ab0b034a77502e503ea96d0
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/290704997
---
 pkgs/development/python-modules/web/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/web/default.nix b/pkgs/development/python-modules/web/default.nix
index 39275ca1eb7a..b14aeeb3294f 100644
--- a/pkgs/development/python-modules/web/default.nix
+++ b/pkgs/development/python-modules/web/default.nix
@@ -2,8 +2,10 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  pythonAtLeast,
   pytestCheckHook,
   cheroot,
+  legacy-cgi,
   dbutils,
   mysqlclient,
   pymysql,
@@ -20,7 +22,9 @@ buildPythonPackage rec {
     sha256 = "5ce684caa240654cae5950da8b4b7bc178812031e08f990518d072bd44ab525e";
   };
 
-  propagatedBuildInputs = [ cheroot ];
+  propagatedBuildInputs = [
+    cheroot
+  ] ++ lib.optional (pythonAtLeast "3.13") legacy-cgi;
 
   # requires multiple running databases
   doCheck = false;
