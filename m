From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/types: WIP type-merge coercedTo
Date: Wed, 30 Oct 2024 01:57:55 +0000
Message-ID: <352252.patch.d0b61ff1de03@nixpkgs.nixlore.dev>
In-Reply-To: <352252@nixpkgs.nixlore.dev>
References: <352252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352252/commits/d0b61ff1de036c2ccb7db0587830490acddab7d3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needs tests.
---
 lib/types.nix | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 6c4a66c4e3c0..65e401bee82f 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1029,8 +1029,26 @@ rec {
         getSubOptions = finalType.getSubOptions;
         getSubModules = finalType.getSubModules;
         substSubModules = m: coercedTo coercedType coerceFunc (finalType.substSubModules m);
-        typeMerge = t: null;
-        functor = (defaultFunctor name) // { wrapped = finalType; };
+        typeMerge = f':
+          let coercedType' = coercedType.typeMerge (f'.coercedType).functor;
+              finalType' = finalType.typeMerge (f'.wrapped).functor;
+              coerceFunc' =
+                if coerceFunc == null
+                then f'.coerceFunc
+                else if f'.coerceFunc == null
+                then coerceFunc
+                else # both are non-null, but only one conversion function can be used
+                  null;
+          in
+             if name == f'.name
+                && coercedType' != null
+                && finalType' != null
+             then functor.type coercedType' coerceFunc' finalType'
+             else null;
+        functor = (defaultFunctor name) // {
+          wrapped = finalType;
+          inherit coercedType coerceFunc;
+        };
         nestedTypes.coercedType = coercedType;
         nestedTypes.finalType = finalType;
       };
