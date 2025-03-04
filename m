From: "Lach" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] types.functionTo: preserve function argument names
Date: Tue, 04 Mar 2025 00:57:17 +0000
Message-ID: <386885.patch.45c09f2230d1@nixpkgs.nixlore.dev>
In-Reply-To: <386885@nixpkgs.nixlore.dev>
References: <386885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386885/commits/45c09f2230d15c22b726e848787d3805be5d04a7
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Yaroslav Bolyukin <iam@lach.pw>
---
 lib/types.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/lib/types.nix b/lib/types.nix
index cda048fd10ca..fd341ac34f8d 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -6,6 +6,7 @@ let
   inherit (lib)
     elem
     flip
+    functionArgs
     isAttrs
     isBool
     isDerivation
@@ -15,6 +16,7 @@ let
     isList
     isString
     isStorePath
+    setFunctionArgs
     throwIf
     toDerivation
     toList
@@ -874,7 +876,13 @@ rec {
       descriptionClass = "composite";
       check = isFunction;
       merge = loc: defs:
-        fnArgs: (mergeDefinitions (loc ++ [ "<function body>" ]) elemType (map (fn: { inherit (fn) file; value = fn.value fnArgs; }) defs)).mergedValue;
+        let
+          merged = fnArgs: (mergeDefinitions (loc ++ [ "<function body>" ]) elemType (map (fn: { inherit (fn) file; value = fn.value fnArgs; }) defs)).mergedValue;
+          args = functionArgs (head defs).value;
+        in
+        if length defs == 1
+        then setFunctionArgs merged args
+        else merged;
       getSubOptions = prefix: elemType.getSubOptions (prefix ++ [ "<function body>" ]);
       getSubModules = elemType.getSubModules;
       substSubModules = m: functionTo (elemType.substSubModules m);
