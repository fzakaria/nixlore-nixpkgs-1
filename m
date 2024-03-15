From: =?utf-8?q?Robert_Sch=C3=BCtz?= <github@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python312Packages.robomachine: normalize pname"
Date: Fri, 15 Mar 2024 02:57:19 +0000
Message-ID: <296048.patch.7e2234554b04@nixpkgs.nixlore.dev>
In-Reply-To: <296048@nixpkgs.nixlore.dev>
References: <296048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296048/commits/7e2234554b047488482d28f2f89853285ee0499d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/robomachine/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/robomachine/default.nix b/pkgs/development/python-modules/robomachine/default.nix
index afcdf0ed3599..613b47a8e601 100644
--- a/pkgs/development/python-modules/robomachine/default.nix
+++ b/pkgs/development/python-modules/robomachine/default.nix
@@ -10,13 +10,12 @@
 }:
 
 buildPythonPackage rec {
-  pname = "robomachine";
+  pname = "RoboMachine";
   version = "0.10.0";
   format = "pyproject";
 
   src = fetchPypi {
-    pname = "RoboMachine";
-    inherit version;
+    inherit pname version;
     hash = "sha256-XrxHaV9U7mZ2TvySHGm6qw1AsoukppzwPq4wufIjL+k=";
   };
 
