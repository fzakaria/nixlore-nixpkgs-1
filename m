From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.asn1-combinators: 0.3.1 -> 0.3.2 Changelog: https://github.com/mirleft/ocaml-asn1-combinators/releases/tag/v0.3.2 Diff: https://github.com/mirleft/ocaml-asn1-combinators/compare/v0.3.1...v0.3.2
Date: Mon, 13 Jan 2025 15:17:06 +0000
Message-ID: <373485.patch.d6ccc9702870@nixpkgs.nixlore.dev>
In-Reply-To: <373485@nixpkgs.nixlore.dev>
References: <373485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373485/commits/d6ccc9702870ed1706153244088c370bd6559b19
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/asn1-combinators/default.nix           | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/asn1-combinators/default.nix b/pkgs/development/ocaml-modules/asn1-combinators/default.nix
index 2530312bfeac..b3781cd522d5 100644
--- a/pkgs/development/ocaml-modules/asn1-combinators/default.nix
+++ b/pkgs/development/ocaml-modules/asn1-combinators/default.nix
@@ -4,23 +4,24 @@
   fetchurl,
   ptime,
   alcotest,
+  ohex,
 }:
 
 buildDunePackage rec {
-  minimalOCamlVersion = "4.08";
+  minimalOCamlVersion = "4.13.0";
 
   pname = "asn1-combinators";
-  version = "0.3.1";
+  version = "0.3.2";
 
   src = fetchurl {
     url = "https://github.com/mirleft/ocaml-asn1-combinators/releases/download/v${version}/asn1-combinators-${version}.tbz";
-    hash = "sha256-+imExupuHhxP4gM/AWWvYRljwkAM4roFEAS3ffxVfE4=";
+    hash = "sha256-KyaYX24nIgc9zZ+ENVvWdX4SZDtaSOMLPAf/fPsNin8=";
   };
 
   propagatedBuildInputs = [ ptime ];
 
   doCheck = true;
-  checkInputs = [ alcotest ];
+  checkInputs = [ alcotest ohex ];
 
   meta = with lib; {
     homepage = "https://github.com/mirleft/ocaml-asn1-combinators";
