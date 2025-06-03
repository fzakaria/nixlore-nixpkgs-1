From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.wasm: 2.0.1 -> 2.0.2
Date: Tue, 03 Jun 2025 22:57:07 +0000
Message-ID: <413741.patch.de6404c09f34@nixpkgs.nixlore.dev>
In-Reply-To: <413741@nixpkgs.nixlore.dev>
References: <413741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413741/commits/de6404c09f34228a933a654779b31c7f2e49d2ad
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/wasm/default.nix            | 89 ++++++++-----------
 1 file changed, 38 insertions(+), 51 deletions(-)

diff --git a/pkgs/development/ocaml-modules/wasm/default.nix b/pkgs/development/ocaml-modules/wasm/default.nix
index 1abe1f060bbd..5af0836ed2ca 100644
--- a/pkgs/development/ocaml-modules/wasm/default.nix
+++ b/pkgs/development/ocaml-modules/wasm/default.nix
@@ -1,55 +1,42 @@
 {
-  stdenv,
   lib,
+  stdenv,
   fetchFromGitHub,
-  ocaml,
-  findlib,
-  ocamlbuild,
+  menhir,
+  odoc,
+  buildDunePackage,
 }:
-
-if lib.versionOlder ocaml.version "4.08" then
-  throw "wasm is not available for OCaml ${ocaml.version}"
-else
-
-  stdenv.mkDerivation rec {
-    pname = "ocaml${ocaml.version}-wasm";
-    version = "2.0.1";
-
-    src = fetchFromGitHub {
-      owner = "WebAssembly";
-      repo = "spec";
-      rev = "opam-${version}";
-      hash = "sha256-5eo8MIui2GxRS5X9az0NlLGZfxi5KGsTI/EaP6m/zts=";
-    };
-
-    nativeBuildInputs = [
-      ocaml
-      findlib
-      ocamlbuild
-    ];
-    strictDeps = true;
-
-    # x86_64-unknown-linux-musl-ld: -r and -pie may not be used together
-    hardeningDisable = lib.optional stdenv.hostPlatform.isStatic "pie";
-
-    makeFlags = [
-      "-C"
-      "interpreter"
-    ];
-
-    createFindlibDestdir = true;
-
-    postInstall = ''
-      mkdir $out/bin
-      cp -L interpreter/wasm $out/bin
-    '';
-
-    meta = {
-      description = "Executable and OCaml library to run, read and write Web Assembly (wasm) files and manipulate their AST";
-      mainProgram = "wasm";
-      license = lib.licenses.asl20;
-      maintainers = [ lib.maintainers.vbgl ];
-      homepage = "https://github.com/WebAssembly/spec/tree/master/interpreter";
-      inherit (ocaml.meta) platforms;
-    };
-  }
+buildDunePackage rec {
+  pname = "wasm";
+  version = "2.0.2";
+
+  minimalOCamlVersion = "4.12";
+
+  src = fetchFromGitHub {
+    owner = "WebAssembly";
+    repo = "spec";
+    tag = "opam-${version}";
+    hash = "sha256-RbVGW6laC3trP6IhtA2tLrAYVbx0Oucox9FgoEvs6LQ=";
+  };
+
+  postUnpack = ''
+    cd "$sourceRoot/interpreter"
+    export sourceRoot=$PWD
+  '';
+
+  # x86_64-unknown-linux-musl-ld: -r and -pie may not be used together
+  hardeningDisable = lib.optional stdenv.hostPlatform.isStatic "pie";
+
+  nativeBuildInputs = [
+    menhir
+    odoc
+  ];
+
+  meta = {
+    description = "Library to read and write WebAssembly (Wasm) files and manipulate their AST";
+    mainProgram = "wasm";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.vbgl ];
+    homepage = "https://github.com/WebAssembly/spec/tree/main/interpreter";
+  };
+}
