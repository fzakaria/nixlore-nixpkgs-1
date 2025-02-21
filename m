From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.wasm_of_ocaml-compiler: init at 6.0.1
Date: Fri, 21 Feb 2025 19:55:58 +0000
Message-ID: <384029.patch.e06b770bf8f7@nixpkgs.nixlore.dev>
In-Reply-To: <384029@nixpkgs.nixlore.dev>
References: <384029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384029/commits/e06b770bf8f72c0cc70134be56e921f148e6898c
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ocaml/js_of_ocaml/compiler-wasm.nix | 41 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/tools/ocaml/js_of_ocaml/compiler-wasm.nix

diff --git a/pkgs/development/tools/ocaml/js_of_ocaml/compiler-wasm.nix b/pkgs/development/tools/ocaml/js_of_ocaml/compiler-wasm.nix
new file mode 100644
index 000000000000..3f8463a665ac
--- /dev/null
+++ b/pkgs/development/tools/ocaml/js_of_ocaml/compiler-wasm.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildDunePackage,
+  binaryen,
+  cmdliner,
+  js_of_ocaml-compiler,
+  menhir,
+  menhirLib,
+  ppxlib,
+  sedlex,
+  yojson,
+}:
+
+buildDunePackage {
+  pname = "wasm_of_ocaml-compiler";
+  inherit (js_of_ocaml-compiler) version src;
+  minimalOCamlVersion = "4.12";
+
+  nativeBuildInputs = [
+    binaryen
+    menhir
+  ];
+
+  buildInputs = [
+    cmdliner
+    ppxlib
+  ];
+
+  propagatedBuildInputs = [
+    js_of_ocaml-compiler
+    menhirLib
+    sedlex
+    yojson
+  ];
+
+  meta = js_of_ocaml-compiler.meta // {
+    description = "Compiler from OCaml bytecode to WebAssembly";
+    mainProgram = "wasm_of_ocaml";
+    maintainers = [ lib.maintainers.stepbrobd ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 7bebc3af9364..ac29de793817 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2012,6 +2012,8 @@ let
 
     wasm = callPackage ../development/ocaml-modules/wasm { };
 
+    wasm_of_ocaml-compiler = callPackage ../development/tools/ocaml/js_of_ocaml/compiler-wasm.nix { };
+
     wayland = callPackage ../development/ocaml-modules/wayland { };
 
     webbrowser = callPackage ../development/ocaml-modules/webbrowser { };
