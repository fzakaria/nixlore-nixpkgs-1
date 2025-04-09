From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] ocamlPackages.eliom: add indentation
Date: Wed, 09 Apr 2025 20:37:13 +0000
Message-ID: <397478.patch.f19a5a361053@nixpkgs.nixlore.dev>
In-Reply-To: <397478@nixpkgs.nixlore.dev>
References: <397478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397478/commits/f19a5a36105300580c4e6d961422677cc917bf2c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/eliom/default.nix           | 95 ++++++++++---------
 1 file changed, 48 insertions(+), 47 deletions(-)

diff --git a/pkgs/development/ocaml-modules/eliom/default.nix b/pkgs/development/ocaml-modules/eliom/default.nix
index 76a901d59a97..001656d6c65a 100644
--- a/pkgs/development/ocaml-modules/eliom/default.nix
+++ b/pkgs/development/ocaml-modules/eliom/default.nix
@@ -20,59 +20,60 @@
 lib.throwIf (lib.versionAtLeast ocaml.version "5.3")
   "eliom is not available for OCaml ${ocaml.version}"
 
-buildDunePackage rec {
-  pname = "eliom";
-  version = "11.1.1";
+  buildDunePackage
+  rec {
+    pname = "eliom";
+    version = "11.1.1";
 
-  src = fetchFromGitHub {
-    owner = "ocsigen";
-    repo = "eliom";
-    rev = version;
-    hash = "sha256-ALuoyO6axNQEeBteBVIFwdoSrbLxxcaSTObAcLPGIvo=";
-  };
+    src = fetchFromGitHub {
+      owner = "ocsigen";
+      repo = "eliom";
+      rev = version;
+      hash = "sha256-ALuoyO6axNQEeBteBVIFwdoSrbLxxcaSTObAcLPGIvo=";
+    };
 
-  nativeBuildInputs = [
-    which
-  ];
-  buildInputs = [
-    js_of_ocaml-ocamlbuild
-    js_of_ocaml-ppx_deriving_json
-    ppx_optcomp
-  ];
+    nativeBuildInputs = [
+      which
+    ];
+    buildInputs = [
+      js_of_ocaml-ocamlbuild
+      js_of_ocaml-ppx_deriving_json
+      ppx_optcomp
+    ];
 
-  propagatedBuildInputs = [
-    js_of_ocaml-lwt
-    js_of_ocaml-ppx
-    js_of_ocaml-tyxml
-    lwt_ppx
-    lwt_react
-    ocsigen_server
-    ocsipersist
-    ppx_deriving
-  ];
+    propagatedBuildInputs = [
+      js_of_ocaml-lwt
+      js_of_ocaml-ppx
+      js_of_ocaml-tyxml
+      lwt_ppx
+      lwt_react
+      ocsigen_server
+      ocsipersist
+      ppx_deriving
+    ];
 
-  strictDeps = true;
+    strictDeps = true;
 
-  setupHook = [ ./setup-hook.sh ];
+    setupHook = [ ./setup-hook.sh ];
 
-  meta = {
-    homepage = "http://ocsigen.org/eliom/";
-    description = "OCaml Framework for programming Web sites and client/server Web applications";
+    meta = {
+      homepage = "http://ocsigen.org/eliom/";
+      description = "OCaml Framework for programming Web sites and client/server Web applications";
 
-    longDescription = ''
-      Eliom is a framework for programming Web sites
-      and client/server Web applications. It introduces new concepts to
-      simplify programming common behaviours and uses advanced static
-      typing features of OCaml to check many properties of the Web site
-      at compile time. If you want to write a Web application, Eliom
-      makes possible to write the whole application as a single program
-      (client and server parts). A syntax extension is used to
-      distinguish both parts and the client side is compiled to JS using
-      Ocsigen Js_of_ocaml.
-    '';
+      longDescription = ''
+        Eliom is a framework for programming Web sites
+        and client/server Web applications. It introduces new concepts to
+        simplify programming common behaviours and uses advanced static
+        typing features of OCaml to check many properties of the Web site
+        at compile time. If you want to write a Web application, Eliom
+        makes possible to write the whole application as a single program
+        (client and server parts). A syntax extension is used to
+        distinguish both parts and the client side is compiled to JS using
+        Ocsigen Js_of_ocaml.
+      '';
 
-    license = lib.licenses.lgpl21;
+      license = lib.licenses.lgpl21;
 
-    maintainers = [ lib.maintainers.gal_bolle ];
-  };
-}
+      maintainers = [ lib.maintainers.gal_bolle ];
+    };
+  }
