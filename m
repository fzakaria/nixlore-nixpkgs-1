From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/meta: add wikiPages attribute
Date: Mon, 28 Oct 2024 19:57:15 +0000
Message-ID: <351969.patch.45ce76c01015@nixpkgs.nixlore.dev>
In-Reply-To: <351969@nixpkgs.nixlore.dev>
References: <351969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351969/commits/45ce76c0101549701db21c43c3e1e3aed77e7ab3
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/misc/meta.nix | 28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/misc/meta.nix b/nixos/modules/misc/meta.nix
index e5ab3a951537..9c550b654678 100644
--- a/nixos/modules/misc/meta.nix
+++ b/nixos/modules/misc/meta.nix
@@ -6,7 +6,16 @@ let
   maintainer = mkOptionType {
     name = "maintainer";
     check = email: elem email (attrValues lib.maintainers);
-    merge = loc: defs: listToAttrs (singleton (nameValuePair (last defs).file (last defs).value));
+    merge = _: defs: listToAttrs (singleton (nameValuePair (last defs).file (last defs).value));
+  };
+
+  moduleListOf = type: types.listOf type // {
+    # Returns list of
+    #   {
+    #     "module-file" = [ type.value ];
+    #   }
+    merge = loc: defs:
+      listToAttrs (map (def: nameValuePair def.file def.value) defs);
   };
 
   listOfMaintainers = types.listOf maintainer // {
@@ -15,10 +24,10 @@ let
     #        "maintainer1 <first@nixos.org>"
     #        "maintainer2 <second@nixos.org>" ];
     #   }
-    merge = loc: defs:
+    merge = _: defs:
       zipAttrs
         (flatten (imap1 (n: def: imap1 (m: def':
-          maintainer.merge (loc ++ ["[${toString n}-${toString m}]"])
+          maintainer.merge null
             [{ inherit (def) file; value = def'; }]) def.value) defs));
   };
 
@@ -44,6 +53,19 @@ in
         '';
       };
 
+      wikiPages = mkOption {
+        type = moduleListOf types.str;
+        internal = true;
+        default = [];
+        example = [
+          "https://wiki.nixos.org/wiki/NixOS"
+        ];
+        # TODO better description!
+        description = ''
+          A link to a NixOS wiki page for this module.
+        '';
+      };
+
       doc = mkOption {
         type = docFile;
         internal = true;
