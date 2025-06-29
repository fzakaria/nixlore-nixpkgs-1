From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] stdenv: pURL - last review suggestion
Date: Sun, 29 Jun 2025 21:54:53 +0000
Message-ID: <421125.patch.0ef545933fb1@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125/commits/0ef545933fb1a707b70cb94b475a07343aa9ae7e
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/check-meta.nix | 41 ++++++++++++++++--------------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index e2464e76ac35..da0e8f4bb182 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -713,33 +713,36 @@ let
                 }
               ) possibleCPEPartsFuns;
 
-          # search for a PURL in the following order:
-          # - locally set
-          # - src.meta.PURL
-          # - srcs[].meta.PURL (for PURL only)
           purlParts = attrs.meta.identifiers.purlParts or { };
+          purlPartsFormatted =
+            if purlParts ? type && purlParts ? spec then "pkg:${purlParts.type}/${purlParts.spec}" else null;
+
+          # search for a PURL in the following order:
           purl =
-            if purlParts ? type && purlParts ? spec then
-              "pkg:${purlParts.type}/${purlParts.spec}"
+            # 1) locally set through API
+            if purlPartsFormatted != null then
+              purlPartsFormatted
             else
+              # 2) locally overwritten through meta.identifiers.purl
               (attrs.src.meta.identifiers.purl or null);
+
+          # search for a PURL in the following order:
           purls =
+            # 1) locally overwritten through meta.identifiers.purls (e.g. extension of list)
             attrs.meta.identifiers.purls or (
-              if purl != null then
-                [ purl ]
+              # 2) locally set through API
+              if purlPartsFormatted != null then
+                [ purlPartsFormatted ]
               else
+                # 3) src.meta.PURL
                 (attrs.src.meta.identifiers.purls or (
-                  # some of the srcs may not have a PURL
-                  filter (purl: purl != null) (
-                    flatten (
-                      map
-                        # get the PURLs from a single derivation
-                        (drv: drv.meta.identifiers.purls or null)
-
-                        # sometimes srcs is a single derivation
-                        (flatten (attrs.srcs or [ ]))
-                    )
-                  )
+                  # 4) srcs.meta.PURL
+                  if !attrs ? srcs then
+                    [ ]
+                  else if isList attrs.srcs then
+                    concatMap (drv: drv.meta.identifiers.purls or [ ]) attrs.srcs
+                  else
+                    attrs.srcs.meta.identifiers.purls or [ ]
                 )
                 )
             );
