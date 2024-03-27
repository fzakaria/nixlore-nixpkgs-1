From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/28] Switch to foldl' per review recommendation.
Date: Wed, 27 Mar 2024 04:33:16 +0000
Message-ID: <299409.patch.3a09ebe26013@nixpkgs.nixlore.dev>
In-Reply-To: <299409@nixpkgs.nixlore.dev>
References: <299409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299409/commits/3a09ebe26013405ce509aeb9a5a53f9bd6039f07
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/network/internal.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/lib/network/internal.nix b/lib/network/internal.nix
index 16aa4c776502..8fdf3ae83f94 100644
--- a/lib/network/internal.nix
+++ b/lib/network/internal.nix
@@ -3,7 +3,6 @@ let
   inherit (lib)
     concatStringsSep
     elemAt
-    fold
     foldl
     genList
     mod
@@ -12,7 +11,12 @@ let
     toInt
     ;
 
-  inherit (builtins) all any toString;
+  inherit (builtins)
+    all
+    any
+    foldl'
+    toString
+    ;
 in
 rec {
   common = {
@@ -48,7 +52,7 @@ rec {
       else if exponent == 0 then
         1
       else
-        fold (x: y: y * base) base (range 2 exponent);
+        foldl' (acc: _: acc * base) 1 (range 1 exponent);
   };
 
   ipv4 = rec {
