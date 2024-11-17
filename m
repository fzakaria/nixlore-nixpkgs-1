From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.spacy-models: fix model builds
Date: Sun, 17 Nov 2024 13:05:11 +0000
Message-ID: <356705.patch.95b84e949e50@nixpkgs.nixlore.dev>
In-Reply-To: <356705@nixpkgs.nixlore.dev>
References: <356705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356705/commits/95b84e949e50f484d5c1a569909ea09a29c13f41
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix various issues with building spaCy models:

- Transformer models now use `spacy-curated-transformers`.
- `sl_core_news_trf` requires `protobuf` and `sentencepiece`.
- `ja` models require `sudachipy` and `sudachidict-core`
- Loosen the `pkuseg` requirement for `zh` models (0.3 -> 1.0 does not
  have API changes).
---
 .../python-modules/spacy/models.nix           | 36 ++++++++++++++-----
 1 file changed, 28 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/spacy/models.nix b/pkgs/development/python-modules/spacy/models.nix
index a8e99669b448..9a78392fb5eb 100644
--- a/pkgs/development/python-modules/spacy/models.nix
+++ b/pkgs/development/python-modules/spacy/models.nix
@@ -9,7 +9,10 @@
   setuptools,
   spacy,
   spacy-pkuseg,
-  spacy-transformers,
+  spacy-curated-transformers,
+  sudachipy,
+  sudachidict-core,
+  transformers,
   writeScript,
   stdenv,
   jq,
@@ -27,7 +30,10 @@ let
 
     let
       lang = builtins.substring 0 2 pname;
-      requires-protobuf = pname == "fr_dep_news_trf" || pname == "uk_core_news_trf";
+      requires-protobuf =
+        pname == "fr_dep_news_trf" || pname == "sl_core_news_trf" || pname == "uk_core_news_trf";
+      requires-sentencepiece = pname == "fr_dep_news_trf" || pname == "sl_core_news_trf";
+      requires-transformers = pname == "uk_core_news_trf";
     in
     buildPythonPackage {
       inherit pname version;
@@ -40,19 +46,33 @@ let
 
       propagatedBuildInputs =
         [ spacy ]
-        ++ lib.optionals (lib.hasSuffix "_trf" pname) [ spacy-transformers ]
+        ++ lib.optionals (lib.hasSuffix "_trf" pname) [ spacy-curated-transformers ]
+        ++ lib.optionals requires-transformers [ transformers ]
+        ++ lib.optionals (lang == "ja") [
+          sudachidict-core
+          sudachipy
+        ]
         ++ lib.optionals (lang == "ru") [ pymorphy3 ]
         ++ lib.optionals (lang == "uk") [
           pymorphy3
           pymorphy3-dicts-uk
         ]
         ++ lib.optionals (lang == "zh") [ spacy-pkuseg ]
-        ++ lib.optionals (pname == "fr_dep_news_trf") [ sentencepiece ];
+        ++ lib.optionals requires-sentencepiece [ sentencepiece ];
 
-      postPatch = lib.optionalString requires-protobuf ''
-        substituteInPlace meta.json \
-          --replace "protobuf<3.21.0" "protobuf"
-      '';
+      postPatch =
+        lib.optionalString requires-protobuf ''
+          substituteInPlace meta.json \
+            --replace-fail "protobuf<3.21.0" "protobuf"
+        ''
+        + lib.optionalString (lang == "zh") ''
+          # Uses numpy 2.x, while the rest of the dependencies still uses
+          # numpy 1.x. Remove once all spaCy packages are updated for
+          # numpy 2.x.
+          cat meta.json
+          substituteInPlace meta.json \
+          --replace-fail "spacy-pkuseg>=1.0.0,<2.0.0" "spacy-pkuseg"
+        '';
 
       nativeBuildInputs = [ setuptools ] ++ lib.optionals requires-protobuf [ protobuf ];
 
