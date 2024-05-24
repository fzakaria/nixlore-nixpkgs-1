From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: build in release mode with link time optimizations
Date: Fri, 24 May 2024 14:19:00 +0000
Message-ID: <314071.rc1613559731@nixpkgs.nixlore.dev>
In-Reply-To: <314071.rc1613557243@nixpkgs.nixlore.dev>
References: <314071@nixpkgs.nixlore.dev> <314071.rc1613557243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314071#discussion_r1613559731
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
> @@ -182,8 +182,12 @@ let
>          ''}
>        '';
>  
> +    mesonBuildType = "release";
>      mesonFlags =
>        [
> +        # LTO optimization
> +        (lib.mesonBool "b_lto" true)

good point
