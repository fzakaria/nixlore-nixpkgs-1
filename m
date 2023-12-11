From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.pipe: Avoid creating scopes
Date: Mon, 11 Dec 2023 03:22:55 +0000
Message-ID: <273467.patch.c8c2ae638aa2@nixpkgs.nixlore.dev>
In-Reply-To: <273467@nixpkgs.nixlore.dev>
References: <273467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273467/commits/c8c2ae638aa2e723a2b3517c4390d3c46d671ee8
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/trivial.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/lib/trivial.nix b/lib/trivial.nix
index caff77190fde..9b7e4563444f 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -58,9 +58,7 @@ rec {
      of the next function, and the last function returns the
      final value.
   */
-  pipe = val: functions:
-    let reverseApply = x: f: f x;
-    in builtins.foldl' reverseApply val functions;
+  pipe = builtins.foldl' (x: f: f x);
 
   # note please don’t add a function like `compose = flip pipe`.
   # This would confuse users, because the order of the functions
