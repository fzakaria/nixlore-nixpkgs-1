From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.vdom:_0.2_=E2=86=92_0.3_(renamed_from?= =?utf-8?q?_ocaml-vdom)?=
Date: Mon, 19 May 2025 20:19:38 +0000
Message-ID: <408850.patch.1d08bc17dd7c@nixpkgs.nixlore.dev>
In-Reply-To: <408850@nixpkgs.nixlore.dev>
References: <408850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408850/commits/1d08bc17dd7c8fa78055ce05f61d0fcef937eb99
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ocaml-vdom/default.nix      | 40 -------------------
 .../ocaml-modules/vdom/default.nix            | 39 ++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 +-
 3 files changed, 42 insertions(+), 41 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/ocaml-vdom/default.nix
 create mode 100644 pkgs/development/ocaml-modules/vdom/default.nix

diff --git a/pkgs/development/ocaml-modules/ocaml-vdom/default.nix b/pkgs/development/ocaml-modules/ocaml-vdom/default.nix
deleted file mode 100644
index e34feb49f0d3..000000000000
--- a/pkgs/development/ocaml-modules/ocaml-vdom/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  fetchurl,
-  buildDunePackage,
-  js_of_ocaml-compiler,
-  gen_js_api,
-  ojs,
-}:
-
-buildDunePackage rec {
-  pname = "ocaml-vdom";
-  version = "0.2";
-  minimalOCamlVersion = "4.08";
-  duneVersion = "3";
-
-  src = fetchurl {
-    url = "https://github.com/LexiFi/ocaml-vdom/archive/refs/tags/v${version}.tar.gz";
-    sha256 = "sha256-FVR0WubW9VJBGVtVaXdJ+O/ghq0w5+BuItFWXkuVYL8=";
-  };
-
-  nativeBuildInputs = [
-    gen_js_api
-  ];
-
-  buildInputs = [
-    gen_js_api
-  ];
-
-  propagatedBuildInputs = [
-    js_of_ocaml-compiler
-    ojs
-  ];
-
-  meta = {
-    homepage = "https://github.com/LexiFi/ocaml-vdom";
-    description = "Elm architecture and (V)DOM for OCaml";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jayesh-bhoot ];
-  };
-}
diff --git a/pkgs/development/ocaml-modules/vdom/default.nix b/pkgs/development/ocaml-modules/vdom/default.nix
new file mode 100644
index 000000000000..918e086397e0
--- /dev/null
+++ b/pkgs/development/ocaml-modules/vdom/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchzip,
+  buildDunePackage,
+  js_of_ocaml-compiler,
+  gen_js_api,
+  ojs,
+}:
+
+buildDunePackage rec {
+  pname = "vdom";
+  version = "0.3";
+  minimalOCamlVersion = "4.08";
+
+  src = fetchzip {
+    url = "https://github.com/LexiFi/ocaml-vdom/archive/refs/tags/${version}.tar.gz";
+    hash = "sha256-mlXOb+KCdHWNL9PAppan7m7JaP83JEjq+tu14JI+NJo=";
+  };
+
+  nativeBuildInputs = [
+    gen_js_api
+  ];
+
+  buildInputs = [
+    gen_js_api
+  ];
+
+  propagatedBuildInputs = [
+    js_of_ocaml-compiler
+    ojs
+  ];
+
+  meta = {
+    homepage = "https://github.com/LexiFi/ocaml-vdom";
+    description = "Elm architecture and (V)DOM for OCaml";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jayesh-bhoot ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 087745078bc6..27d54dfe05a4 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1467,7 +1467,7 @@ let
 
         ocaml-version = callPackage ../development/ocaml-modules/ocaml-version { };
 
-        ocaml-vdom = callPackage ../development/ocaml-modules/ocaml-vdom { };
+        ocaml-vdom = throw "2023-10-09: ocamlPackages.ocaml-vdom was renamed to ocamlPackages.vdom";
 
         ocamlbuild =
           if lib.versionOlder "4.03" ocaml.version then
@@ -2122,6 +2122,8 @@ let
 
         vchan = callPackage ../development/ocaml-modules/vchan { };
 
+        vdom = callPackage ../development/ocaml-modules/vdom { };
+
         vector = callPackage ../development/ocaml-modules/vector { };
 
         vg = callPackage ../development/ocaml-modules/vg { };
