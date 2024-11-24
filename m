From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 4.2.3 -> 4.3.0
Date: Sun, 24 Nov 2024 08:14:20 +0000
Message-ID: <358085.rc1855391469@nixpkgs.nixlore.dev>
In-Reply-To: <358085.rc1855259876@nixpkgs.nixlore.dev>
References: <358085@nixpkgs.nixlore.dev> <358085.rc1855259876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358085#discussion_r1855391469
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -108,13 +112,13 @@ in
> [...]
>    srcs = [
>      (fetchzip {
>        name = "source";
>        url = "https://download.blender.org/source/blender-${finalAttrs.version}.tar.xz";
> -      hash = "sha256-58wgduTHGfuYohaPjNuAnLFrpXOosEYOk5gJvbxTlQk=";
> +      hash = "sha256-eB67wn5TXiB1+yS3ZF40uzliO/jcm55anffdJT++O24=";
>      })
>      (fetchgit {

Rebuilding with the below patch, though I am not clearly understanding, why this didn't fail with a hash-missmatch in the first place..

```patch
diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index 7145bec93cd9..398fca214ef4 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -125,7 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://projects.blender.org/blender/blender-assets.git";
       rev = "v${finalAttrs.version}";
       fetchLFS = true;
-      hash = "sha256-vepK0inPMuleAJBSipwoI99nMBBiFaK/eSMHDetEtjY=";
+      hash = "sha256-3w/SHhbwXkHp8UlCGjxvm1znT1yfuZSnXSWWRTe/C0s=";
     })
   ];
 
```
