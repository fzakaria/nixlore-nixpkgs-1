From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.directories: 0.5 -> 0.6 Changelog: https://github.com/OCamlPro/directories/releases/tag/0.6 Diff: https://github.com/OCamlPro/directories/compare/0.5...0.6
Date: Sat, 07 Jun 2025 08:13:46 +0000
Message-ID: <414677.patch.53692ab9d307@nixpkgs.nixlore.dev>
In-Reply-To: <414677@nixpkgs.nixlore.dev>
References: <414677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414677/commits/53692ab9d307a9cc860a14d0f452e7e68181a4ae
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/directories/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/directories/default.nix b/pkgs/development/ocaml-modules/directories/default.nix
index e90a1ce19222..5b3cbb4bef49 100644
--- a/pkgs/development/ocaml-modules/directories/default.nix
+++ b/pkgs/development/ocaml-modules/directories/default.nix
@@ -2,11 +2,12 @@
   lib,
   fetchFromGitHub,
   buildDunePackage,
+  fpath,
 }:
 
 buildDunePackage rec {
   pname = "directories";
-  version = "0.5";
+  version = "0.6";
   useDune2 = true;
 
   minimalOCamlVersion = "4.07";
@@ -15,9 +16,13 @@ buildDunePackage rec {
     owner = "ocamlpro";
     repo = pname;
     rev = version;
-    sha256 = "sha256-31CGhmmfOORJ1ewgp+IU+p1+f2kfX/W+lxK7EGU62vc=";
+    sha256 = "sha256-c/9ChiSODD1K7YsMj65tjErAwXeWvEQ8BkAcUvsr19c=";
   };
 
+  propagatedBuildInputs = [
+    fpath
+  ];
+
   meta = {
     homepage = "https://github.com/ocamlpro/directories";
     description = "OCaml library that provides configuration, cache and data paths (and more!) following the suitable conventions on Linux, macOS and Windows";
