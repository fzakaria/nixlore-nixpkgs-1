From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.zipAttrs: Remove needless function wrapping
Date: Sun, 03 Mar 2024 03:18:13 +0000
Message-ID: <292937.patch.4338bfde0949@nixpkgs.nixlore.dev>
In-Reply-To: <292937@nixpkgs.nixlore.dev>
References: <292937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292937/commits/4338bfde0949860f33fe4ab0e1b8684d8db34323
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Returning the partially applied `zipAttrsWith fn` is the same as `sets: zipAttrsWith fn sets`.
---
 lib/attrsets.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 4f7d795c397f..d62d64f6c1d2 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -870,10 +870,7 @@ rec {
      Type:
        zipAttrs :: [ AttrSet ] -> AttrSet
   */
-  zipAttrs =
-    # List of attribute sets to zip together.
-    sets:
-    zipAttrsWith (name: values: values) sets;
+  zipAttrs = zipAttrsWith (name: values: values);
 
   /*
     Merge a list of attribute sets together using the `//` operator.
