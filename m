From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] stdenv: pURL review suggestions - move all logic to mkDerivation
Date: Sun, 29 Jun 2025 21:54:47 +0000
Message-ID: <421125.patch.87977474f180@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125/commits/87977474f1802bb0a5dbc1e5ad60ce7f04624cc7
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2511.section.md          |  2 +-
 pkgs/build-support/go/module.nix              |  6 ----
 .../python/mk-python-derivation.nix           |  6 ----
 pkgs/development/ruby-modules/gem/default.nix |  3 --
 pkgs/stdenv/generic/check-meta.nix            | 29 +++++++++++++++++--
 5 files changed, 27 insertions(+), 19 deletions(-)

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 1e88dfe174a4..93c5143f9679 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -176,7 +176,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Metadata identifier purl (Package URL, https://github.com/package-url/purl-spec) has been added for fetchgit, fetchpypi and fetchFromGithub fetchers and derivations for Perl, Python, Ruby and Golang derivations have been adjusted to reuse these informations. Package URL's enables a reliable identification and locatization of software packages. Maintainers of derivations using the adopted fetchers should rely on the `drv.src.meta.identifiers.v1.purl` default identifier and can enhance their `drv.meta.identifiers.v1.purls` list once they would like to have additional identifiers. Maintainers using fetchurl for `drv.src` are urged to adopt their `drv.meta.identifiers.purlParts` for proper identification.
+- Metadata identifier purl (Package URL, https://github.com/package-url/purl-spec) has been added for fetchgit, fetchpypi and fetchFromGithub fetchers and mkDerivation has been adjusted to reuse these informations. Package URL's enables a reliable identification and locatization of software packages. Maintainers of derivations using the adopted fetchers should rely on the `drv.src.meta.identifiers.v1.purl` default identifier and can enhance their `drv.meta.identifiers.v1.purls` list once they would like to have additional identifiers. Maintainers using fetchurl for `drv.src` are urged to adopt their `drv.meta.identifiers.purlParts` for proper identification.
 
 - Added `rewriteURL` attribute to the nixpkgs `config`, to allow for rewriting the URLs downloaded by `fetchurl`.
 
diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 2ed86cb759c7..00ba03533e34 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -424,12 +424,6 @@ lib.extendMkDerivation {
       meta = {
         # Add default meta information.
         platforms = go.meta.platforms or lib.platforms.all;
-        identifiers = {
-          ${if (finalAttrs.src.meta.identifiers.purl or null) != null then "purl" else null} =
-            finalAttrs.src.meta.identifiers.purl;
-          ${if (finalAttrs.src.meta.identifiers.purls or null) != null then "purls" else null} =
-            finalAttrs.src.meta.identifiers.purls;
-        };
       }
       // meta;
     };
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index fa0916fa5a6e..eb8e76101c49 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -416,12 +416,6 @@ let
         # default to python's platforms
         platforms = python.meta.platforms;
         isBuildPythonPackage = python.meta.platforms;
-        identifiers = {
-          ${if (finalAttrs.src.meta.identifiers.purl or null) != null then "purl" else null} =
-            finalAttrs.src.meta.identifiers.purl;
-          ${if (finalAttrs.src.meta.identifiers.purls or null) != null then "purls" else null} =
-            finalAttrs.src.meta.identifiers.purls;
-        };
       }
       // meta;
     }
diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index 8da6bd0d9f0c..7ea5a32d70cc 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -307,9 +307,6 @@ lib.makeOverridable (
         platforms = ruby.meta.platforms;
         mainProgram = gemName;
       }
-      // (lib.optionalAttrs ((attrs.src.meta or { }) ? identifiers) {
-        inherit (attrs.src.meta) identifiers;
-      })
       // meta;
     }
   )
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index cd690197939b..09d5362fc7fe 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -34,6 +34,7 @@ let
     toList
     isList
     elem
+    flatten
     ;
 
   inherit (lib.meta)
@@ -711,12 +712,34 @@ let
                 }
               ) possibleCPEPartsFuns;
 
+          # search for a pURL in the following order:
+          # - locally set
+          # - src.meta.pURL
+          # - srcs[].meta.pURL (for pURLs only)
           purlParts = attrs.meta.identifiers.purlParts or { };
           purl =
-            attrs.meta.identifiers.purl or (
-              if purlParts ? type && purlParts ? spec then "pkg:${purlParts.type}/${purlParts.spec}" else null
+            if purlParts ? type && purlParts ? spec then
+              "pkg:${purlParts.type}/${purlParts.spec}"
+            else
+              (attrs.src.meta.identifiers.purl or null);
+          purls =
+            attrs.meta.identifiers.purls or (
+              if purl != null then
+                [ purl ]
+              else
+                (attrs.src.meta.identifiers.purls or (
+                  # some of the srcs may not have a pURL
+                  builtins.filter (purl: purl != null) (
+                    map
+                      # get the pURLs from a single derivation
+                      (derivation: derivation.meta.identifiers.purls or null)
+
+                      # sometimes srcs is a single derivation
+                      (flatten (attrs.srcs or [ ]))
+                  )
+                )
+                )
             );
-          purls = attrs.meta.identifiers.purls or (optional (purl != null) purl);
 
           v1 = {
             inherit
