From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] Avoid top-level `with ...;` in pkgs/development/tools/pew/default.nix
Date: Mon, 25 Mar 2024 21:35:07 +0000
Message-ID: <299022.patch.b102c18646f1@nixpkgs.nixlore.dev>
In-Reply-To: <299022@nixpkgs.nixlore.dev>
References: <299022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299022/commits/b102c18646f1626dd6734e46fb0807a905b7a188
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pew/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/pew/default.nix b/pkgs/development/tools/pew/default.nix
index adcfc0efd4c7..e7e6105d304d 100644
--- a/pkgs/development/tools/pew/default.nix
+++ b/pkgs/development/tools/pew/default.nix
@@ -1,6 +1,13 @@
-{ lib, python3, fetchPypi }:
+{ lib, python3Packages, fetchPypi }:
 
-with python3.pkgs;
+let
+  inherit (python3Packages)
+    buildPythonApplication
+    setuptools
+    virtualenv
+    virtualenv-clone
+    ;
+in
 
 buildPythonApplication rec {
   pname = "pew";
