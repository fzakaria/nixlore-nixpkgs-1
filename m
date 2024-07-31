From: "ibizaman" <ibizapeanut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] pass path to cond
Date: Wed, 31 Jul 2024 22:10:53 +0000
Message-ID: <331384.patch.40a77abd7db0@nixpkgs.nixlore.dev>
In-Reply-To: <331384@nixpkgs.nixlore.dev>
References: <331384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331384/commits/40a77abd7db05167af4a10a1052d8aa26785eb71
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix   | 4 ++--
 lib/tests/misc.nix | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index 6178b81553b2..49538e727565 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -1263,9 +1263,9 @@ rec {
     data:
     let
       recurse = path: val:
-        if isAttrs val && cond val
+        if isAttrs val && cond path val
         then mapAttrs (n: v: recurse (path ++ [n]) v) val
-        else if isList val && cond val
+        else if isList val && cond path val
         then imap0 (i: v: recurse (path ++ [i]) v) val
         else f path val;
     in
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index 43722f83b544..b1c57832f7a4 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -2533,7 +2533,7 @@ runTests {
           e = { a = 0; };
         };
       in
-        mapDataRecursiveCond (x: true) (path: x: path) (
+        mapDataRecursiveCond (path: x: true) (path: x: path) (
           attr
           // { nestedAttr = attr; }
           // { nestedList = [ attr attr ]; }
