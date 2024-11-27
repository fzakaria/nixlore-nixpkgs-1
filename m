From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/22] slightly better variable names
Date: Wed, 27 Nov 2024 20:55:41 +0000
Message-ID: <359668.patch.f173ac6dcd40@nixpkgs.nixlore.dev>
In-Reply-To: <359668@nixpkgs.nixlore.dev>
References: <359668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359668/commits/f173ac6dcd4082845b4bb38f0d8352215e82a751
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/attrsets.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/attrsets.nix b/lib/attrsets.nix
index e14362059213..fbef0a74863a 100644
--- a/lib/attrsets.nix
+++ b/lib/attrsets.nix
@@ -517,16 +517,16 @@ rec {
   #
   # In most cases, you'd typically use the non-' version of this function.
   associateWithAttrPath' =
-    previousPath: name: remaining:
+    previousPath: current: remaining:
     let
-      currentPath = previousPath ++ optional (name != null) name; # Null denotes the root
+      currentPath = previousPath ++ optional (current != null) current; # Null denotes the root
     in
     if
       isString remaining # Any string is a terminator
     then
       [ (nameValuePair remaining currentPath) ]
     else
-      concatMap (nextName: associateWithAttrPath' currentPath nextName remaining.${nextName}) (
+      concatMap (next: associateWithAttrPath' currentPath next remaining.${next}) (
         attrNames remaining
       );
 
