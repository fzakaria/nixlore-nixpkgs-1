From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.asn1-combinators: modernized and formatted derivation
Date: Mon, 13 Jan 2025 15:17:07 +0000
Message-ID: <373485.patch.ee1da980544a@nixpkgs.nixlore.dev>
In-Reply-To: <373485@nixpkgs.nixlore.dev>
References: <373485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373485/commits/ee1da980544acc452f4474cc22c112be2cfc4b32
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/asn1-combinators/default.nix       | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/ocaml-modules/asn1-combinators/default.nix b/pkgs/development/ocaml-modules/asn1-combinators/default.nix
index b3781cd522d5..81e26af0a8e9 100644
--- a/pkgs/development/ocaml-modules/asn1-combinators/default.nix
+++ b/pkgs/development/ocaml-modules/asn1-combinators/default.nix
@@ -21,12 +21,16 @@ buildDunePackage rec {
   propagatedBuildInputs = [ ptime ];
 
   doCheck = true;
-  checkInputs = [ alcotest ohex ];
+  checkInputs = [
+    alcotest
+    ohex
+  ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/mirleft/ocaml-asn1-combinators";
+    changelog = "https://github.com/mirleft/ocaml-asn1-combinators/blob/v${version}/CHANGES.md";
     description = "Combinators for expressing ASN.1 grammars in OCaml";
-    license = licenses.isc;
-    maintainers = with maintainers; [ vbgl ];
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ vbgl ];
   };
 }
