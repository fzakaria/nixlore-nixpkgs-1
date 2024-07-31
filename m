From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_vkquake:_1.22.3_=E2=86=92_1.31.0?=
Date: Wed, 31 Jul 2024 17:59:51 +0000
Message-ID: <329327.rc1698899481@nixpkgs.nixlore.dev>
In-Reply-To: <329327.rc1698390315@nixpkgs.nixlore.dev>
References: <329327@nixpkgs.nixlore.dev> <329327.rc1698390315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329327#discussion_r1698899481
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
> @@ -34,19 +56,16 @@ stdenv.mkDerivation rec {
> [...]
>  
>    postFixup = ''
> +    cp vkquake "$out/bin"
>      wrapProgram $out/bin/vkquake \
>        --prefix LD_LIBRARY_PATH : ${vulkan-loader}/lib
>    '';
>  
> -  enableParallelBuilding = true;

`enableParallelBuilding` is set to true by default when using Meson: https://ryantm.github.io/nixpkgs/hooks/meson/
