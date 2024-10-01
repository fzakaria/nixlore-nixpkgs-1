From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] build-support/ocaml: deprecate minimumOCamlVersion
Date: Tue, 01 Oct 2024 13:41:33 +0000
Message-ID: <345708.patch.c8a89ccd4da2@nixpkgs.nixlore.dev>
In-Reply-To: <345708@nixpkgs.nixlore.dev>
References: <345708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345708/commits/c8a89ccd4da2b30a34fa68f8e086354608662bea
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/ocaml/oasis.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/build-support/ocaml/oasis.nix b/pkgs/build-support/ocaml/oasis.nix
index 91daad59050d..6fc0bd919bba 100644
--- a/pkgs/build-support/ocaml/oasis.nix
+++ b/pkgs/build-support/ocaml/oasis.nix
@@ -1,16 +1,17 @@
 { lib, stdenv, ocaml_oasis, ocaml, findlib, ocamlbuild }:
 
 { pname, version, nativeBuildInputs ? [], meta ? { platforms = ocaml.meta.platforms or []; },
-  minimumOCamlVersion ? null,
   createFindlibDestdir ? true,
   dontStrip ? true,
   ...
 }@args:
 
-if args ? minimumOCamlVersion &&
-   lib.versionOlder ocaml.version args.minimumOCamlVersion
-then throw "${pname}-${version} is not available for OCaml ${ocaml.version}"
-else
+lib.warnIf (args ? minimumOCamlVersion)
+  "The `minimumOCamlVersion` argument is deprecated, use `minimalOCamlVersion` instead."
+
+lib.throwIf ((args ? minimumOCamlVersion && lib.versionOlder ocaml.version args.minimumOCamlVersion) ||
+             (args ? minimalOCamlVersion && lib.versionOlder ocaml.version args.minimalOCamlVersion))
+  "${pname}-${version} is not available for OCaml ${ocaml.version}"
 
 stdenv.mkDerivation (args // {
   name = "ocaml${ocaml.version}-${pname}-${version}";
