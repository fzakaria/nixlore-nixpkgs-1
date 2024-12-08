From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: re-implement compare in nix
Date: Sun, 08 Dec 2024 06:56:58 +0000
Message-ID: <362844.rc1874629146@nixpkgs.nixlore.dev>
In-Reply-To: <362844.rc1874626684@nixpkgs.nixlore.dev>
References: <362844@nixpkgs.nixlore.dev> <362844.rc1874626684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362844#discussion_r1874629146
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/eval/compare/utils.nix b/ci/eval/compare/utils.nix
> @@ -0,0 +1,125 @@
> [...]
> +  groupByKernel =
> +    systemPaths:
> +    let
> +      systemPaths' = builtins.map _processSystemPath systemPaths;
> +
> +      filterKernel =
> +        kernel:
> +        lib.unique (

```patch
diff --git ci/eval/compare/utils.nix ci/eval/compare/utils.nix
index 5f7e39262215..6d260e5d34b3 100644
--- ci/eval/compare/utils.nix
+++ ci/eval/compare/utils.nix
@@ -36,8 +36,8 @@ rec {
   # ]
   extractPackageNames =
     packageSystemPaths:
-    lib.unique (
-      lib.filter (n: n != "") (map (attrName: (_processSystemPath attrName).name) packageSystemPaths)
+    builtins.attrNames (
+      builtins.removeAttrs (builtins.groupBy (packageSystemPath: (_processSystemPath packageSystemPath).name) packageSystemPaths) [""]
     );
 
   # Computes a diff between two attrs
@@ -92,8 +92,8 @@ rec {
 
       filterKernel =
         kernel:
-        lib.unique (
-          lib.map (systemPath: systemPath.name) (
+        builtins.attrNames (
+          builtins.groupBy (systemPath: systemPath.name) (
             builtins.filter (systemPath: lib.hasSuffix kernel systemPath.system) systemPaths'
           )
         );
```
