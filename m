From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.lua-ml: 0.9.2 -> 0.9.4
Date: Thu, 05 Jun 2025 14:41:23 +0000
Message-ID: <414245.patch.4168f7e18586@nixpkgs.nixlore.dev>
In-Reply-To: <414245@nixpkgs.nixlore.dev>
References: <414245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414245/commits/4168f7e18586083223db3342214cde79fcab672e
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lindig/lua-ml/compare/0.9.2...0.9.4
---
 .../ocaml-modules/lua-ml/default.nix          | 66 ++++++-------------
 1 file changed, 21 insertions(+), 45 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lua-ml/default.nix b/pkgs/development/ocaml-modules/lua-ml/default.nix
index 1ea40e57d002..45c0637e5de3 100644
--- a/pkgs/development/ocaml-modules/lua-ml/default.nix
+++ b/pkgs/development/ocaml-modules/lua-ml/default.nix
@@ -1,49 +1,25 @@
 {
-  stdenv,
   lib,
   fetchFromGitHub,
-  ocaml,
-  findlib,
-  ocamlbuild,
-  opaline,
+  buildDunePackage,
 }:
-
-if lib.versionOlder ocaml.version "4.07" then
-  throw "lua-ml is not available for OCaml ${ocaml.version}"
-else
-
-  stdenv.mkDerivation rec {
-    pname = "lua-ml";
-    name = "ocaml${ocaml.version}-${pname}-${version}";
-    version = "0.9.2";
-
-    src = fetchFromGitHub {
-      owner = "lindig";
-      repo = pname;
-      rev = version;
-      sha256 = "sha256-xkjsjKD89W7Y5XK8kfL/ZErYKS14z0u0QCARN0DbTC8=";
-    };
-
-    nativeBuildInputs = [
-      opaline
-      ocaml
-      findlib
-      ocamlbuild
-    ];
-
-    strictDeps = true;
-
-    buildFlags = [ "lib" ];
-
-    installPhase = ''
-      opaline -prefix $out -libdir $OCAMLFIND_DESTDIR
-    '';
-
-    meta = {
-      description = "Embeddable Lua 2.5 interpreter implemented in OCaml";
-      inherit (src.meta) homepage;
-      inherit (ocaml.meta) platforms;
-      license = lib.licenses.bsd2;
-      maintainers = [ lib.maintainers.vbgl ];
-    };
-  }
+buildDunePackage rec {
+  pname = "lua-ml";
+  version = "0.9.4";
+
+  minimalOCamlVersion = "4.07";
+
+  src = fetchFromGitHub {
+    owner = "lindig";
+    repo = "lua-ml";
+    tag = version;
+    hash = "sha256-kMBTHzmlrRWNpWwG321jYcM61rE1J3YQkygSrfnZ6Wc=";
+  };
+
+  meta = {
+    description = "Embeddable Lua 2.5 interpreter implemented in OCaml";
+    inherit (src.meta) homepage;
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+}
