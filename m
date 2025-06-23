From: "sodiboo" <git@sodi.boo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.types.attrTag: expose suboptions at correct level
Date: Mon, 23 Jun 2025 06:44:14 +0000
Message-ID: <419176.patch.7c871446f4a6@nixpkgs.nixlore.dev>
In-Reply-To: <419176@nixpkgs.nixlore.dev>
References: <419176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419176/commits/7c871446f4a6761177b3ec49c544c05a9639487f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b3c9916455799123301a534ba604880e7cc1d7e5)
---
 lib/tests/modules/types-attrTag.nix | 2 +-
 lib/types.nix                       | 7 +------
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/lib/tests/modules/types-attrTag.nix b/lib/tests/modules/types-attrTag.nix
index 82d6e3c17590..f30c1fc904f8 100644
--- a/lib/tests/modules/types-attrTag.nix
+++ b/lib/tests/modules/types-attrTag.nix
@@ -7,7 +7,7 @@
 let
   inherit (lib) mkOption types;
   forceDeep = x: builtins.deepSeq x x;
-  mergedSubOption = (options.merged.type.getSubOptions options.merged.loc).extensible."merged.<name>";
+  mergedSubOption = (options.merged.type.getSubOptions options.merged.loc).extensible;
 in
 {
   options = {
diff --git a/lib/types.nix b/lib/types.nix
index 715da842ac01..ff50039da38f 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -919,12 +919,7 @@ let
           description = "attribute-tagged union";
           descriptionClass = "noun";
           getSubOptions =
-            prefix:
-            mapAttrs (tagName: tagOption: {
-              "${lib.showOption prefix}" = tagOption // {
-                loc = prefix ++ [ tagName ];
-              };
-            }) tags;
+            prefix: mapAttrs (tagName: tagOption: tagOption // { loc = prefix ++ [ tagName ]; }) tags;
           check = v: isAttrs v && length (attrNames v) == 1 && tags ? ${head (attrNames v)};
           merge =
             loc: defs:
