From: "4ever2" <3417013+4ever2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] review changes
Date: Thu, 11 Jul 2024 12:46:46 +0000
Message-ID: <326305.patch.9409a4b41aac@nixpkgs.nixlore.dev>
In-Reply-To: <326305@nixpkgs.nixlore.dev>
References: <326305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326305/commits/9409a4b41aac75c7fceb9d1e116abf4d07b3667d
X-GitHub-Login: 4ever2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/elm-extraction/default.nix    | 43 ++++++++++++++-----
 1 file changed, 32 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/coq-modules/elm-extraction/default.nix b/pkgs/development/coq-modules/elm-extraction/default.nix
index 9087d83b163a..92c1bf512014 100644
--- a/pkgs/development/coq-modules/elm-extraction/default.nix
+++ b/pkgs/development/coq-modules/elm-extraction/default.nix
@@ -1,27 +1,48 @@
-{ lib, mkCoqDerivation, which, coq
-  , metacoq, version ? null }:
+{
+  lib,
+  mkCoqDerivation,
+  which,
+  coq,
+  metacoq,
+  version ? null,
+}:
 
-with lib; mkCoqDerivation {
+with lib;
+mkCoqDerivation {
   pname = "elm-extraction";
   repo = "coq-elm-extraction";
   owner = "AU-COBRA";
   domain = "github.com";
 
   inherit version;
-  defaultVersion = with versions; switch [coq.coq-version metacoq.version] [
-    { cases = ["8.17" "1.3.1-8.17"]; out = "0.1.0"; }
-    { cases = ["8.18" "1.3.1-8.18"]; out = "0.1.0"; }
-    { cases = ["8.19" "1.3.1-8.19"]; out = "0.1.0"; }
-  ] null;
+  defaultVersion =
+    with versions;
+    switch
+      [
+        coq.coq-version
+        metacoq.version
+      ]
+      [
+        {
+          cases = [
+            (range "8.17" "8.20")
+            (range "1.3.1" "1.3.2")
+          ];
+          out = "0.1.0";
+        }
+      ]
+      null;
 
   release."0.1.0".sha256 = "EWjubBHsxAl2HuRAfJI3B9qzP2mj89eh0CUc8y7/7Ds=";
-  release."0.1.0".rev = "v0.1.0";
 
   releaseRev = v: "v${v}";
 
-  propagatedBuildInputs = [ coq.ocamlPackages.findlib metacoq ];
+  propagatedBuildInputs = [
+    coq.ocamlPackages.findlib
+    metacoq
+  ];
 
-  patchPhase = ''patchShebangs ./tests/process-extraction-examples.sh'';
+  postPatch = ''patchShebangs ./tests/process-extraction-examples.sh'';
 
   meta = {
     description = "A framework for extracting Coq programs to Elm";
