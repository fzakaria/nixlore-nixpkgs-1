From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.atd: 2.15.0 -> 2.16.0 Changelog: https://github.com/ahrefs/atd/releases/tag/2.16.0 Diff: https://github.com/ahrefs/atd/compare/2.15.0...2.16.0
Date: Fri, 31 Jan 2025 14:52:52 +0000
Message-ID: <378289.patch.4b28fee206ac@nixpkgs.nixlore.dev>
In-Reply-To: <378289@nixpkgs.nixlore.dev>
References: <378289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378289/commits/4b28fee206ac2d2f9532dc1639ac329f7bccfcb1
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/atd/default.nix | 17 +++++++----
 .../ocaml-modules/atdgen/codec-runtime.nix    | 16 +++++++++--
 .../ocaml-modules/atdgen/default.nix          | 28 +++++++++++++------
 .../ocaml-modules/atdgen/runtime.nix          | 14 ++++++----
 4 files changed, 53 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/ocaml-modules/atd/default.nix b/pkgs/development/ocaml-modules/atd/default.nix
index c956c430fc2e..8cc128b85b1d 100644
--- a/pkgs/development/ocaml-modules/atd/default.nix
+++ b/pkgs/development/ocaml-modules/atd/default.nix
@@ -8,11 +8,16 @@
   re,
   yojson,
   nixosTests,
+  version ? "2.16.0",
 }:
-
-buildDunePackage rec {
+let
+  atdgen-codec-runtime-override = atdgen-codec-runtime.override {
+    inherit version;
+  };
+in
+buildDunePackage {
   pname = "atd";
-  inherit (atdgen-codec-runtime) version src;
+  inherit (atdgen-codec-runtime-override) version src;
 
   minimalOCamlVersion = "4.08";
 
@@ -28,11 +33,11 @@ buildDunePackage rec {
     smoke-test = nixosTests.atd;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Syntax for cross-language type definitions";
     homepage = "https://github.com/mjambon/atd";
-    license = licenses.mit;
-    maintainers = with maintainers; [ aij ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aij ];
     mainProgram = "atdcat";
   };
 }
diff --git a/pkgs/development/ocaml-modules/atdgen/codec-runtime.nix b/pkgs/development/ocaml-modules/atdgen/codec-runtime.nix
index 494b8bcb3517..a90759118c39 100644
--- a/pkgs/development/ocaml-modules/atdgen/codec-runtime.nix
+++ b/pkgs/development/ocaml-modules/atdgen/codec-runtime.nix
@@ -2,15 +2,25 @@
   lib,
   buildDunePackage,
   fetchurl,
+  version ? "2.16.0",
 }:
 
-buildDunePackage rec {
+let
+  hash =
+    if version == "2.16.0" then
+      "sha256-Wea0RWICQcvWkBqEKzNmg6+w6xJbOtv+4ovZTNVODe8="
+    else if version == "2.15.0" then
+      "sha256-ukJ5vtVNE9zz9nA6SzF0TbgV3yLAUC2ZZdbGdM4IOTM="
+    else
+      throw "unsupported version";
+in
+buildDunePackage {
   pname = "atdgen-codec-runtime";
-  version = "2.15.0";
+  inherit version;
 
   src = fetchurl {
     url = "https://github.com/ahrefs/atd/releases/download/${version}/atd-${version}.tbz";
-    hash = "sha256-ukJ5vtVNE9zz9nA6SzF0TbgV3yLAUC2ZZdbGdM4IOTM=";
+    inherit hash;
   };
 
   meta = {
diff --git a/pkgs/development/ocaml-modules/atdgen/default.nix b/pkgs/development/ocaml-modules/atdgen/default.nix
index d36b364c2cd7..f18104406cc5 100644
--- a/pkgs/development/ocaml-modules/atdgen/default.nix
+++ b/pkgs/development/ocaml-modules/atdgen/default.nix
@@ -6,29 +6,41 @@
   atdgen-runtime,
   re,
   python3,
+  biniou,
 }:
-
+let
+  version = "2.15.0";
+  atdgen-codec-runtime-2-15-0 = atdgen-codec-runtime.override {
+    inherit version;
+  };
+  atdgen-runtime-2-15-0 = atdgen-runtime.override {
+    inherit version;
+  };
+  atd-2-15-0 = atd.override {
+    inherit version;
+  };
+in
+# atdgen is deprecated since atd 2.16.0 was released
 buildDunePackage {
   pname = "atdgen";
-  inherit (atdgen-codec-runtime) version src;
-
-  duneVersion = "3";
+  inherit (atdgen-codec-runtime-2-15-0) version src;
 
   buildInputs = [
-    atd
+    atd-2-15-0
     re
   ];
 
-  propagatedBuildInputs = [ atdgen-runtime ];
+  propagatedBuildInputs = [ atdgen-runtime-2-15-0 ];
 
   doCheck = true;
   nativeCheckInputs = [
-    atd
+    atd-2-15-0
     (python3.withPackages (ps: [ ps.jsonschema ]))
+    biniou
   ];
   checkInputs = [
     alcotest
-    atdgen-codec-runtime
+    atdgen-codec-runtime-2-15-0
   ];
 
   meta = (builtins.removeAttrs atd.meta [ "mainProgram" ]) // {
diff --git a/pkgs/development/ocaml-modules/atdgen/runtime.nix b/pkgs/development/ocaml-modules/atdgen/runtime.nix
index f0442d46a30f..4a4c392517d0 100644
--- a/pkgs/development/ocaml-modules/atdgen/runtime.nix
+++ b/pkgs/development/ocaml-modules/atdgen/runtime.nix
@@ -3,21 +3,25 @@
   atdgen-codec-runtime,
   biniou,
   yojson,
+  version ? "2.16.0",
 }:
-
-buildDunePackage rec {
+let
+  atdgen-codec-runtime-override = atdgen-codec-runtime.override {
+    inherit version;
+  };
+in
+buildDunePackage {
   pname = "atdgen-runtime";
-  inherit (atdgen-codec-runtime) version src;
+  inherit (atdgen-codec-runtime-override) version src;
 
   minimalOCamlVersion = "4.08";
-  duneVersion = "3";
 
   propagatedBuildInputs = [
     biniou
     yojson
   ];
 
-  meta = atdgen-codec-runtime.meta // {
+  meta = atdgen-codec-runtime-override.meta // {
     description = "Runtime library for code generated by atdgen";
   };
 
