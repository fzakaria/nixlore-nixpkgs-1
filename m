From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_ocamlPackages.mrmime:_0.5.0_=E2=86=92_0.6.1?=
Date: Fri, 06 Sep 2024 07:56:12 +0000
Message-ID: <340016.patch.7f6ea456b399@nixpkgs.nixlore.dev>
In-Reply-To: <340016@nixpkgs.nixlore.dev>
References: <340016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340016/commits/7f6ea456b399fd236418125e267553f7fdbaa119
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mrmime/default.nix          | 31 +++++++------------
 1 file changed, 11 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mrmime/default.nix b/pkgs/development/ocaml-modules/mrmime/default.nix
index a2d118765616..8e9a3e1049e1 100644
--- a/pkgs/development/ocaml-modules/mrmime/default.nix
+++ b/pkgs/development/ocaml-modules/mrmime/default.nix
@@ -2,14 +2,12 @@
 , alcotest
 , angstrom
 , base64
-, bigarray-compat
 , bigarray-overlap
 , bigstringaf
 , buildDunePackage
 , cmdliner
 , emile
-, fetchzip
-, fmt
+, fetchurl
 , fpath
 , hxd
 , ipaddr
@@ -17,56 +15,49 @@
 , ke
 , lib
 , mirage-crypto-rng
-, ocaml
 , pecu
 , prettym
 , ptime
 , rosetta
-, rresult
 , unstrctrd
 , uutf
 }:
 
 buildDunePackage rec {
   pname = "mrmime";
-  version = "0.5.0";
+  version = "0.6.1";
 
-  src = fetchzip {
-    url = "https://github.com/mirage/mrmime/releases/download/v${version}/mrmime-v${version}.tbz";
-    sha256 = "14k67v0b39b8jq3ny2ymi8g8sqx2gd81mlzsjphdzdqnlx6fk716";
+  src = fetchurl {
+    url = "https://github.com/mirage/mrmime/releases/download/v${version}/mrmime-${version}.tbz";
+    hash = "sha256-Dzsr7xPzu5RIzIdubF4OAAjHJY7CdBVnHRZxQbcCsBY=";
   };
 
-  duneVersion = "3";
-
-  buildInputs = [ cmdliner hxd ];
-
   propagatedBuildInputs = [
     angstrom
     base64
     emile
-    fmt
     ipaddr
     ke
     pecu
     prettym
     ptime
     rosetta
-    rresult
     unstrctrd
     uutf
-    afl-persistent
-    bigarray-compat
     bigarray-overlap
     bigstringaf
-    fpath
-    mirage-crypto-rng
   ];
 
   checkInputs = [
+    afl-persistent
     alcotest
+    cmdliner
+    fpath
+    hxd
     jsonm
+    mirage-crypto-rng
   ];
-  doCheck = lib.versionOlder ocaml.version "5.0";
+  doCheck = true;
 
   meta = {
     description = "Parser and generator of mail in OCaml";
