From: "Pierre Roux" <pierre.roux@onera.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coqPackages.coq-elpi: rstore overridability on Coq < 9.0
Date: Tue, 18 Feb 2025 16:08:29 +0000
Message-ID: <383144.patch.b6bc0daf4f7a@nixpkgs.nixlore.dev>
In-Reply-To: <383144@nixpkgs.nixlore.dev>
References: <383144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383144/commits/b6bc0daf4f7a8cfb3b5856de0ae0a34a56083bd4
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../coq-modules/coq-elpi/default.nix          | 19 ++++++++++++++++---
 1 file changed, 16 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/coq-modules/coq-elpi/default.nix b/pkgs/development/coq-modules/coq-elpi/default.nix
index 9fe57b01822c..815e792d4b38 100644
--- a/pkgs/development/coq-modules/coq-elpi/default.nix
+++ b/pkgs/development/coq-modules/coq-elpi/default.nix
@@ -132,9 +132,9 @@ patched-derivation3 = patched-derivation2.overrideAttrs
 patched-derivation4 = patched-derivation3.overrideAttrs
   (
     o:
-    # this is just a wrapper for rocPackages.bignums for Rocq >= 9.0
-    lib.optionalAttrs (coq.version != null && (coq.version == "dev"
-                       || lib.versions.isGe "9.0" coq.version)) {
+    # this is just a wrapper for rocPackages.rocq-elpi for Rocq >= 9.0
+    if coq.version != null && (coq.version == "dev"
+                               || lib.versions.isGe "9.0" coq.version) then {
       configurePhase = ''
         echo no configuration
       '';
@@ -146,6 +146,19 @@ patched-derivation4 = patched-derivation3.overrideAttrs
       '';
       propagatedBuildInputs = o.propagatedBuildInputs
         ++ [ rocqPackages.rocq-elpi ];
+    } else lib.optionalAttrs (o.version != null && (o.version == "dev"
+                              || lib.versions.isGe "2.5.0" o.version)) {
+      configurePhase = ''
+        make dune-files || true
+      '';
+      buildPhase = ''
+        dune build -p rocq-elpi @install ''${enableParallelBuilding:+-j $NIX_BUILD_CORES}
+      '';
+      installPhase = ''
+        dune install --root . rocq-elpi --prefix=$out --libdir $OCAMLFIND_DESTDIR
+        mkdir $out/lib/coq/
+        mv $OCAMLFIND_DESTDIR/coq $out/lib/coq/${coq.coq-version}
+      '';
     }
   );
 in patched-derivation4
