From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/67] Avoid top-level `with ...;` in pkgs/development/tools/agda-pkg/default.nix
Date: Tue, 19 Mar 2024 23:07:57 +0000
Message-ID: <297289.patch.9706a8a13393@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/9706a8a133930378c145475c0a89ba677c25fa14
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/agda-pkg/default.nix | 23 +++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/agda-pkg/default.nix b/pkgs/development/tools/agda-pkg/default.nix
index 81af5e195895..c789fcc5cd63 100644
--- a/pkgs/development/tools/agda-pkg/default.nix
+++ b/pkgs/development/tools/agda-pkg/default.nix
@@ -3,7 +3,26 @@
 , fetchPypi
 }:
 
-with python3Packages;
+let
+  inherit (lib) licenses maintainers;
+
+  inherit (python3Packages)
+    buildPythonApplication
+    click
+    click-log
+    distlib
+    gitpython
+    humanize
+    jinja2
+    natsort
+    pony
+    ponywhoosh
+    pythonOlder
+    pyyaml
+    requests
+    whoosh
+    ;
+in
 
 buildPythonApplication rec {
   pname = "agda-pkg";
@@ -38,7 +57,7 @@ buildPythonApplication rec {
     ponywhoosh
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://agda.github.io/agda-pkg/";
     description = "Package manager for Agda";
     license = licenses.mit;
