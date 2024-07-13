From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocamlbuild: 0.14.3 for OCaml < 4.07
Date: Sat, 13 Jul 2024 13:33:53 +0000
Message-ID: <326825.patch.79bf517ab257@nixpkgs.nixlore.dev>
In-Reply-To: <326825@nixpkgs.nixlore.dev>
References: <326825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326825/commits/79bf517ab25749b928f3f5c63c703cb521504a19
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/ocaml/ocamlbuild/default.nix         | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/ocaml/ocamlbuild/default.nix b/pkgs/development/tools/ocaml/ocamlbuild/default.nix
index 0c8fd4b4e7b4..6696a99977a0 100644
--- a/pkgs/development/tools/ocaml/ocamlbuild/default.nix
+++ b/pkgs/development/tools/ocaml/ocamlbuild/default.nix
@@ -1,13 +1,19 @@
-{ lib, stdenv, fetchFromGitHub, ocaml, findlib }:
-stdenv.mkDerivation rec {
+{ lib, stdenv, fetchFromGitHub, ocaml, findlib
+, version ? if lib.versionAtLeast ocaml.version "4.07" then "0.15.0" else "0.14.3"
+}:
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "ocaml${ocaml.version}-ocamlbuild";
-  version = "0.15.0";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "ocaml";
     repo = "ocamlbuild";
-    rev = version;
-    sha256 = "sha256-j4Nd5flyvshIo+XFtBS0fKqdd9YcxYsjE7ty6rZLDRc=";
+    rev = finalAttrs.version;
+    hash = {
+      "0.14.3" = "sha256-dfcNu4ugOYu/M0rRQla7lXum/g1UzncdLGmpPYo0QUM=";
+      "0.15.0" = "sha256-j4Nd5flyvshIo+XFtBS0fKqdd9YcxYsjE7ty6rZLDRc=";
+    }."${finalAttrs.version}";
   };
 
   createFindlibDestdir = true;
@@ -38,4 +44,4 @@ stdenv.mkDerivation rec {
     mainProgram = "ocamlbuild";
     inherit (ocaml.meta) platforms;
   };
-}
+})
