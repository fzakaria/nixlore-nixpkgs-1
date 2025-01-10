From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.ulex: mark as unavailable for ocaml 5.0+
Date: Fri, 10 Jan 2025 22:02:23 +0000
Message-ID: <372762.patch.51457da6e17e@nixpkgs.nixlore.dev>
In-Reply-To: <372762@nixpkgs.nixlore.dev>
References: <372762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372762/commits/51457da6e17e7f40e1b685c83bc0f4e5a9653263
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ulex/default.nix            | 76 ++++++++++---------
 1 file changed, 40 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ulex/default.nix b/pkgs/development/ocaml-modules/ulex/default.nix
index bbc26d8650f8..ac98285c101f 100644
--- a/pkgs/development/ocaml-modules/ulex/default.nix
+++ b/pkgs/development/ocaml-modules/ulex/default.nix
@@ -23,39 +23,43 @@ let
       };
 in
 
-stdenv.mkDerivation rec {
-  name = "ocaml${ocaml.version}-${pname}-${version}";
-  inherit (param) version;
-
-  src = fetchFromGitHub {
-    owner = "whitequark";
-    repo = pname;
-    rev = "v${version}";
-    inherit (param) sha256;
-  };
-
-  createFindlibDestdir = true;
-
-  nativeBuildInputs = [
-    ocaml
-    findlib
-    ocamlbuild
-    camlp4
-  ];
-  propagatedBuildInputs = [ camlp4 ];
-
-  strictDeps = true;
-
-  buildFlags = [
-    "all"
-    "all.opt"
-  ];
-
-  meta = {
-    inherit (src.meta) homepage;
-    description = "Lexer generator for Unicode and OCaml";
-    license = lib.licenses.mit;
-    inherit (ocaml.meta) platforms;
-    maintainers = [ lib.maintainers.roconnor ];
-  };
-}
+lib.throwIf (lib.versionAtLeast ocaml.version "5.0")
+  "ulex is not available for OCaml ${ocaml.version}"
+
+  stdenv.mkDerivation
+  rec {
+    name = "ocaml${ocaml.version}-${pname}-${version}";
+    inherit (param) version;
+
+    src = fetchFromGitHub {
+      owner = "whitequark";
+      repo = pname;
+      rev = "v${version}";
+      inherit (param) sha256;
+    };
+
+    createFindlibDestdir = true;
+
+    nativeBuildInputs = [
+      ocaml
+      findlib
+      ocamlbuild
+      camlp4
+    ];
+    propagatedBuildInputs = [ camlp4 ];
+
+    strictDeps = true;
+
+    buildFlags = [
+      "all"
+      "all.opt"
+    ];
+
+    meta = {
+      inherit (src.meta) homepage;
+      description = "Lexer generator for Unicode and OCaml";
+      license = lib.licenses.mit;
+      inherit (ocaml.meta) platforms;
+      maintainers = [ lib.maintainers.roconnor ];
+    };
+  }
