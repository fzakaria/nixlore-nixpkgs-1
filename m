From: "Julien Malka" <julien@malka.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib: fix merging of functions
Date: Mon, 12 Aug 2024 12:06:50 +0000
Message-ID: <334120.patch.fd38f55c96d6@nixpkgs.nixlore.dev>
In-Reply-To: <334120@nixpkgs.nixlore.dev>
References: <334120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334120/commits/fd38f55c96d633da672027960aa8212a1c6c86e2
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/options.nix b/lib/options.nix
index f4d0d9d36cfc..8c9899a58e8c 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -246,7 +246,7 @@ rec {
   mergeDefaultOption = loc: defs:
     let list = getValues defs; in
     if length list == 1 then head list
-    else if all isFunction list then x: mergeDefaultOption loc (map (f: f x) list)
+    else if all isFunction list then x: mergeDefaultOption loc (map (def: def // { value = def.value x; }) defs)
     else if all isList list then concatLists list
     else if all isAttrs list then foldl' lib.mergeAttrs {} list
     else if all isBool list then foldl' lib.or false list
