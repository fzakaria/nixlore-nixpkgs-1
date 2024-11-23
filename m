From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 4.2.3 -> 4.3.0
Date: Sat, 23 Nov 2024 04:46:44 +0000
Message-ID: <358085.rc1855079735@nixpkgs.nixlore.dev>
In-Reply-To: <358085.rc1855012693@nixpkgs.nixlore.dev>
References: <358085@nixpkgs.nixlore.dev> <358085.rc1855012693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358085#discussion_r1855079735
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -281,7 +284,10 @@ stdenv.mkDerivation (finalAttrs: {
>        pugixml
>        python3
>        python3Packages.materialx
> +      shaderc
>        tbb
> +      vulkan-headers
> +      vulkan-loader

E.g.

```diff
diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index 60a932a61914..ca34870d9279 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -93,6 +93,7 @@ let
   openImageDenoiseSupport =
     (!stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) || stdenv.hostPlatform.isDarwin;
   openUsdSupport = !stdenv.hostPlatform.isDarwin;
+  vulkanSupport = !stdenv.hostPlatform.isDarwin;
 
   python3 = python3Packages.python;
   pyPkgsOpenusd = python3Packages.openusd.override { withOsl = false; };
@@ -284,10 +285,7 @@ stdenv.mkDerivation (finalAttrs: {
       pugixml
       python3
       python3Packages.materialx
-      shaderc
       tbb
-      vulkan-headers
-      vulkan-loader
       zlib
       zstd
     ]
@@ -331,7 +329,12 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optional colladaSupport opencollada
     ++ lib.optional jackaudioSupport libjack2
-    ++ lib.optional spaceNavSupport libspnav;
+    ++ lib.optional spaceNavSupport libspnav
+    ++ lib.optionals vulkanSupport [
+      shaderc
+      vulkan-headers
+      vulkan-loader
+    ];
 
   pythonPath =
     let

```

What do you think?
