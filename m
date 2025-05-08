From: "Pierre Villemot" <pierre.villemot@ocamlpro.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Install dllcamlzip.so into the stublibs directory
Date: Thu, 08 May 2025 22:54:17 +0000
Message-ID: <405401.patch.e8026be12b2d@nixpkgs.nixlore.dev>
In-Reply-To: <405401@nixpkgs.nixlore.dev>
References: <405401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405401/commits/e8026be12b2dca476dd5b54cb6012c64334a32f0
X-GitHub-Login: Halbaroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

camlzip installs this file in `site-lib/zip` but dune expects to find it
in `site-lib/stublibs`.
---
 pkgs/development/ocaml-modules/camlzip/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/camlzip/default.nix b/pkgs/development/ocaml-modules/camlzip/default.nix
index e36453d216fe..5c7158673043 100644
--- a/pkgs/development/ocaml-modules/camlzip/default.nix
+++ b/pkgs/development/ocaml-modules/camlzip/default.nix
@@ -63,8 +63,6 @@ stdenv.mkDerivation {
 
   inherit (param) patches;
 
-  createFindlibDestdir = true;
-
   postPatch =
     param.postPatchInit
     + ''
@@ -78,6 +76,10 @@ stdenv.mkDerivation {
     "allopt"
   ];
 
+  preInstall = ''
+    mkdir -p $out/lib/ocaml/${ocaml.version}/site-lib/stublibs
+  '';
+
   postInstall = ''
     ln -s $out/lib/ocaml/${ocaml.version}/site-lib/{,caml}zip
   '';
