From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lib.sortProperties: Reduce the number of envs
Date: Tue, 12 Dec 2023 08:39:15 +0000
Message-ID: <273737.patch.b0092bc75221@nixpkgs.nixlore.dev>
In-Reply-To: <273737@nixpkgs.nixlore.dev>
References: <273737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273737/commits/b0092bc75221ea5ec68ebaea0839837e43eaa007
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index b61623e360d7..a514c8c956b5 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -944,15 +944,15 @@ let
   /* Sort a list of properties.  The sort priority of a property is
      defaultOrderPriority by default, but can be overridden by wrapping the property
      using mkOrder. */
-  sortProperties = defs:
+  sortProperties =
     let
       strip = def:
         if def.value._type or "" == "order"
         then def // { value = def.value.content; inherit (def.value) priority; }
         else def;
-      defs' = map strip defs;
       compare = a: b: (a.priority or defaultOrderPriority) < (b.priority or defaultOrderPriority);
-    in sort compare defs';
+    in
+    defs: sort compare (map strip defs);
 
   # This calls substSubModules, whose entire purpose is only to ensure that
   # option declarations in submodules have accurate position information.
