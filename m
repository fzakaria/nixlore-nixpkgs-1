From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lib.types.uniq: Check inner type
Date: Sat, 10 Feb 2024 01:53:30 +0000
Message-ID: <287630.patch.e3c6d4a333b1@nixpkgs.nixlore.dev>
In-Reply-To: <287630@nixpkgs.nixlore.dev>
References: <287630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287630/commits/e3c6d4a333b1bfa800d00ec93b8521958459f59e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now reuse the `unique` type, which implements this.
Keeping the duplication around would be bad at this point.

(cherry picked from commit bd285d2c11a4d906ba5a15ee2472f33dfa113546)
---
 lib/types.nix | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index 3bc1f5914e42..4e24c6c78ddf 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -602,18 +602,7 @@ rec {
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
