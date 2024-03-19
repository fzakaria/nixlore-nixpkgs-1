From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/67] Avoid top-level `with ...;` in pkgs/development/tools/reno/default.nix
Date: Tue, 19 Mar 2024 23:08:14 +0000
Message-ID: <297289.patch.ef9091a7ffac@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/ef9091a7ffac3a297cba5ad53ae5f88f8d5b76bd
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/reno/default.nix | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/reno/default.nix b/pkgs/development/tools/reno/default.nix
index f687583888f2..51831e3ecbfe 100644
--- a/pkgs/development/tools/reno/default.nix
+++ b/pkgs/development/tools/reno/default.nix
@@ -5,7 +5,25 @@
 , fetchPypi
 }:
 
-with python3Packages; buildPythonApplication rec {
+let
+  inherit (lib) licenses maintainers;
+
+  inherit (python3Packages)
+    buildPythonApplication
+    docutils
+    dulwich
+    fixtures
+    pbr
+    pytestCheckHook
+    pyyaml
+    setuptools
+    sphinx
+    testscenarios
+    testtools
+    ;
+in
+
+buildPythonApplication rec {
   pname = "reno";
   version = "3.1.0";
 
@@ -50,7 +68,7 @@ with python3Packages; buildPythonApplication rec {
     $out/bin/reno -h
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Release Notes Manager";
     mainProgram = "reno";
     homepage = "https://docs.openstack.org/reno/latest";
