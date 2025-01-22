From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] buildPython*: move argument-dependent let-in variables down below finalAttrs
Date: Wed, 22 Jan 2025 20:28:58 +0000
Message-ID: <375921.patch.2b6cde5354dc@nixpkgs.nixlore.dev>
In-Reply-To: <375921@nixpkgs.nixlore.dev>
References: <375921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375921/commits/2b6cde5354dc21362b30113ebb2f63dd1c384762
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit is intentionally unformatted
for smoother merging and rebasing experience.
---
 .../interpreters/python/mk-python-derivation.nix       | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 39263a887639..3f919a095df7 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -206,6 +206,11 @@ in
 }@attrs:
 
 let
+  # Keep extra attributes from `attrs`, e.g., `patchPhase', etc.
+  self = (
+    stdenv.mkDerivation (
+      finalAttrs:
+      let
   format' =
     assert (pyproject != null) -> (format == null);
     if pyproject != null then
@@ -270,10 +275,7 @@ let
 
   isSetuptoolsDependency = isSetuptoolsDependency' (attrs.pname or null);
 
-  # Keep extra attributes from `attrs`, e.g., `patchPhase', etc.
-  self = (
-    stdenv.mkDerivation (
-      finalAttrs:
+      in
       (cleanAttrs attrs)
       // {
 
