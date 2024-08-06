From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_vkquake:_1.22.3_=E2=86=92_1.31.0?=
Date: Tue, 06 Aug 2024 09:37:58 +0000
Message-ID: <329327.rc1705233820@nixpkgs.nixlore.dev>
In-Reply-To: <329327.patch.10b32454ad5f@nixpkgs.nixlore.dev>
References: <329327@nixpkgs.nixlore.dev> <329327.patch.10b32454ad5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329327#discussion_r1705233820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
> @@ -34,19 +54,16 @@ stdenv.mkDerivation rec {
> [...]
>    env = lib.optionalAttrs stdenv.isDarwin {
>      NIX_CFLAGS_COMPILE = "-Wno-error=unused-but-set-variable";
>    };
>  
>    postFixup = ''
> +    cp vkquake "$out/bin"
>      wrapProgram $out/bin/vkquake \
>        --prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib

```suggestion
    patchelf $out/bin/vkquake \
      --add-rpath ${lib.makeLibraryPath [ vulkan-loader ]}
```
we can avoid setting LD_LIBRARY_PATH
