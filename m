From: "znd4" <znd4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: add completions
Date: Thu, 16 Jan 2025 17:55:45 +0000
Message-ID: <374349.rc1918971774@nixpkgs.nixlore.dev>
In-Reply-To: <374349.patch.6b04132c51af@nixpkgs.nixlore.dev>
References: <374349@nixpkgs.nixlore.dev> <374349.patch.6b04132c51af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374349#discussion_r1918971774
X-GitHub-Login: znd4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tilt/binary.nix b/pkgs/by-name/ti/tilt/binary.nix
> @@ -21,16 +23,30 @@ buildGoModule rec {
> [...]
>      homepage = "https://tilt.dev/";
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [ anton-dessiatov ];
>    };
> -}
> +}).overrideAttrs
> +  (old: {
> +    postInstall =

It didn't seem like `postInstall` is a supported argument of `buildGoModule`. sorry if the way I've done this is bad form in nixpkgs
