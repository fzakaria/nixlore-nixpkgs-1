From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib.types.uniq: Check inner type
Date: Sun, 28 Jan 2024 13:15:40 +0000
Message-ID: <284512.patch.bd285d2c11a4@nixpkgs.nixlore.dev>
In-Reply-To: <284512@nixpkgs.nixlore.dev>
References: <284512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284512/commits/bd285d2c11a4d906ba5a15ee2472f33dfa113546
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now reuse the `unique` type, which implements this.
Keeping the duplication around would be bad at this point.
---
 lib/types.nix | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 284c8df24f67..e6353e3f43c7 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -613,18 +613,7 @@ rec {
       nestedTypes.elemType = elemType;
     };
 
-    # Value of given type but with no merging (i.e. `uniq list`s are not concatenated).
-    uniq = elemType: mkOptionType rec {
-      name = "uniq";
-      inherit (elemType) description descriptionClass check;
-      merge = mergeOneOption;
-      emptyValue = elemType.emptyValue;
-      getSubOptions = elemType.getSubOptions;
-      getSubModules = elemType.getSubModules;
-      substSubModules = m: uniq (elemType.substSubModules m);
-      functor = (defaultFunctor name) // { wrapped = elemType; };
-      nestedTypes.elemType = elemType;
-    };
+    uniq = unique { message = ""; };
 
     unique = { message }: type: mkOptionType rec {
       name = "unique";
