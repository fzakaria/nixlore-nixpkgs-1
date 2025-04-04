From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.gettext:_0.4.2_=E2=86=92_0.5.0?=
Date: Fri, 04 Apr 2025 04:38:49 +0000
Message-ID: <395927.patch.8c542f5f917c@nixpkgs.nixlore.dev>
In-Reply-To: <395927@nixpkgs.nixlore.dev>
References: <395927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395927/commits/8c542f5f917c4b5c8f149cda0037046739314760
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ocaml-gettext/camomile.nix  | 13 +++-----
 .../ocaml-modules/ocaml-gettext/default.nix   | 30 +++++++++++-------
 .../ocaml-modules/ocaml-gettext/stub.nix      | 31 +++++++------------
 3 files changed, 33 insertions(+), 41 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-gettext/camomile.nix b/pkgs/development/ocaml-modules/ocaml-gettext/camomile.nix
index 14e3aedf49d3..b6398c4e8470 100644
--- a/pkgs/development/ocaml-modules/ocaml-gettext/camomile.nix
+++ b/pkgs/development/ocaml-modules/ocaml-gettext/camomile.nix
@@ -1,11 +1,9 @@
 {
   lib,
   buildDunePackage,
-  ocaml,
   ocaml_gettext,
   camomile,
-  ounit,
-  fileutils,
+  ounit2,
 }:
 
 buildDunePackage {
@@ -13,15 +11,12 @@ buildDunePackage {
   inherit (ocaml_gettext) src version;
 
   propagatedBuildInputs = [
-    (camomile.override { version = "1.0.2"; })
+    camomile
     ocaml_gettext
   ];
 
-  doCheck = lib.versionAtLeast ocaml.version "4.08";
-  checkInputs = [
-    ounit
-    fileutils
-  ];
+  doCheck = true;
+  checkInputs = [ ounit2 ];
 
   meta = (builtins.removeAttrs ocaml_gettext.meta [ "mainProgram" ]) // {
     description = "Internationalization library using camomile (i18n)";
diff --git a/pkgs/development/ocaml-modules/ocaml-gettext/default.nix b/pkgs/development/ocaml-modules/ocaml-gettext/default.nix
index 79330a0999e5..1b32c0eb997c 100644
--- a/pkgs/development/ocaml-modules/ocaml-gettext/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-gettext/default.nix
@@ -1,22 +1,30 @@
 {
   lib,
   fetchurl,
+  fetchpatch,
+  applyPatches,
   buildDunePackage,
   cppo,
   gettext,
   fileutils,
-  ounit,
+  ounit2,
 }:
 
 buildDunePackage rec {
   pname = "gettext";
-  version = "0.4.2";
-
-  minimalOCamlVersion = "4.03";
-
-  src = fetchurl {
-    url = "https://github.com/gildor478/ocaml-gettext/releases/download/v${version}/gettext-v${version}.tbz";
-    sha256 = "19ynsldb21r539fiwz1f43apsdnx7hj2a2d9qr9wg2hva9y2qrwb";
+  version = "0.5.0";
+
+  src = applyPatches {
+    src = fetchurl {
+      url = "https://github.com/gildor478/ocaml-gettext/releases/download/v${version}/gettext-${version}.tbz";
+      hash = "sha256-CN2d9Vsq8YOOIxK+S+lCtDddvBjCrtDKGSRIh1DjT10=";
+    };
+    # Disable dune sites
+    # See https://github.com/gildor478/ocaml-gettext/pull/37
+    patches = fetchpatch {
+      url = "https://github.com/gildor478/ocaml-gettext/commit/5462396bee53cb13d8d6fde4c6d430412a17b64d.patch";
+      hash = "sha256-tOR+xgZTadvNeQpZnFTJEvZglK8P+ySvYnE3c1VWvKQ=";
+    };
   };
 
   nativeBuildInputs = [ cppo ];
@@ -26,12 +34,10 @@ buildDunePackage rec {
     fileutils
   ];
 
-  # Tests for version 0.4.2 are not compatible with OUnit 2.2.6
+  # Tests of version 0.5.0 fail
   doCheck = false;
 
-  checkInputs = [ ounit ];
-
-  dontStrip = true;
+  checkInputs = [ ounit2 ];
 
   meta = with lib; {
     description = "OCaml Bindings to gettext";
diff --git a/pkgs/development/ocaml-modules/ocaml-gettext/stub.nix b/pkgs/development/ocaml-modules/ocaml-gettext/stub.nix
index f5e287e87b82..29cd032dd4b5 100644
--- a/pkgs/development/ocaml-modules/ocaml-gettext/stub.nix
+++ b/pkgs/development/ocaml-modules/ocaml-gettext/stub.nix
@@ -1,31 +1,22 @@
 {
   lib,
   buildDunePackage,
-  ocaml,
   ocaml_gettext,
   dune-configurator,
-  ounit,
+  ounit2,
 }:
 
-lib.throwIf (lib.versionAtLeast ocaml.version "5.0")
-  "gettext-stub is not available for OCaml ${ocaml.version}"
+buildDunePackage {
+  pname = "gettext-stub";
+  inherit (ocaml_gettext) src version;
 
-  buildDunePackage
-  {
+  minimalOCamlVersion = "4.14";
 
-    pname = "gettext-stub";
+  buildInputs = [ dune-configurator ];
+  propagatedBuildInputs = [ ocaml_gettext ];
 
-    inherit (ocaml_gettext) src version;
+  doCheck = true;
+  checkInputs = [ ounit2 ];
 
-    minimalOCamlVersion = "4.06";
-
-    buildInputs = [ dune-configurator ];
-
-    propagatedBuildInputs = [ ocaml_gettext ];
-
-    doCheck = lib.versionAtLeast ocaml.version "4.08";
-
-    checkInputs = [ ounit ];
-
-    meta = builtins.removeAttrs ocaml_gettext.meta [ "mainProgram" ];
-  }
+  meta = builtins.removeAttrs ocaml_gettext.meta [ "mainProgram" ];
+}
