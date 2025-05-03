From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvdb_11: fix clang template erros
Date: Sat, 03 May 2025 08:59:50 +0000
Message-ID: <399141.c2848529313@nixpkgs.nixlore.dev>
In-Reply-To: <399141@nixpkgs.nixlore.dev>
References: <399141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399141#issuecomment-2848529313
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just successfully built blender from master with openvdb 12 using the following patch:

``` patch
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -63,7 +63,7 @@
   openjpeg,
   openpgl,
   opensubdiv,
-  openvdb_11,
+  openvdb,
   openxr-loader,
   pkg-config,
   potrace,
@@ -255,7 +255,7 @@ stdenv'.mkDerivation (finalAttrs: {
       openjpeg
       openpgl
       (opensubdiv.override { inherit cudaSupport; })
-      openvdb_11
+      openvdb
       potrace
       pugixml
       python3
```

Maybe we should just apply this patch and drop openvdb_11 completely from nixpkgs?
