From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.dream: init at 1.0.0-alpha8
Date: Wed, 12 Feb 2025 08:33:50 +0000
Message-ID: <381398.patch.9c103e1e224c@nixpkgs.nixlore.dev>
In-Reply-To: <381398@nixpkgs.nixlore.dev>
References: <381398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381398/commits/9c103e1e224cda4e525d3b872c4b54a4b0b3112a
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/dream/default.nix           | 67 +++++++++++++++++++
 .../ocaml-modules/dream/httpun.patch          | 20 ++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 3 files changed, 89 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/dream/default.nix
 create mode 100644 pkgs/development/ocaml-modules/dream/httpun.patch

diff --git a/pkgs/development/ocaml-modules/dream/default.nix b/pkgs/development/ocaml-modules/dream/default.nix
new file mode 100644
index 000000000000..d35993507938
--- /dev/null
+++ b/pkgs/development/ocaml-modules/dream/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildDunePackage,
+  dream-pure,
+  lwt_ppx,
+  camlp-streams,
+  caqti-lwt,
+  cstruct,
+  digestif,
+  dream-httpaf,
+  graphql-lwt,
+  h2-lwt-unix,
+  httpun-lwt-unix,
+  httpun-ws,
+  lambdasoup,
+  lwt_ssl,
+  magic-mime,
+  markup,
+  mirage-clock,
+  mirage-crypto-rng,
+  mirage-crypto-rng-lwt,
+  multipart_form-lwt,
+  ssl,
+  unstrctrd,
+  uri,
+  yojson,
+}:
+
+buildDunePackage {
+  pname = "dream";
+
+  inherit (dream-pure) version src;
+
+  # Compatibility with httpun 0.2.0 and h2 0.13
+  patches = [ ./httpun.patch ];
+
+  buildInputs = [ lwt_ppx ];
+
+  propagatedBuildInputs = [
+    camlp-streams
+    caqti-lwt
+    cstruct
+    digestif
+    dream-httpaf
+    dream-pure
+    graphql-lwt
+    h2-lwt-unix
+    httpun-lwt-unix
+    httpun-ws
+    lambdasoup
+    lwt_ssl
+    magic-mime
+    markup
+    mirage-clock
+    mirage-crypto-rng
+    mirage-crypto-rng-lwt
+    multipart_form-lwt
+    ssl
+    unstrctrd
+    uri
+    yojson
+  ];
+
+  meta = dream-pure.meta // {
+    description = "Tidy, feature-complete Web framework";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/dream/httpun.patch b/pkgs/development/ocaml-modules/dream/httpun.patch
new file mode 100644
index 000000000000..fe47b4e6ba45
--- /dev/null
+++ b/pkgs/development/ocaml-modules/dream/httpun.patch
@@ -0,0 +1,20 @@
+diff --git a/src/http/adapt.ml b/src/http/adapt.ml
+index c6bd416..5b01e17 100644
+--- a/src/http/adapt.ml
++++ b/src/http/adapt.ml
+@@ -74,7 +74,7 @@ let forward_body
+     response
+     (Httpun.Body.Writer.write_string body)
+     (Httpun.Body.Writer.write_bigstring body)
+-    (Httpun.Body.Writer.flush body)
++    (fun f -> Httpun.Body.Writer.flush body (fun _ -> f ()))
+     (fun _code -> Httpun.Body.Writer.close body)
+ 
+ let forward_body_h2
+@@ -85,5 +85,5 @@ let forward_body_h2
+     response
+     (H2.Body.Writer.write_string body)
+     (H2.Body.Writer.write_bigstring body)
+-    (H2.Body.Writer.flush body)
++    (fun f -> H2.Body.Writer.flush body (fun _ -> f ()))
+     (fun _code -> H2.Body.Writer.close body)
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 4418bb88d782..fcd91264cbb5 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -383,6 +383,8 @@ let
 
     dot-merlin-reader = callPackage ../development/tools/ocaml/merlin/dot-merlin-reader.nix { };
 
+    dream = callPackage ../development/ocaml-modules/dream { };
+
     dream-httpaf = callPackage ../development/ocaml-modules/dream/httpaf.nix { };
 
     dream-pure = callPackage ../development/ocaml-modules/dream/pure.nix { };
