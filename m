From: "znd4" <znd4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: add completions
Date: Thu, 16 Jan 2025 19:16:28 +0000
Message-ID: <374349.rc1919074364@nixpkgs.nixlore.dev>
In-Reply-To: <374349.rc1918971774@nixpkgs.nixlore.dev>
References: <374349@nixpkgs.nixlore.dev> <374349.rc1918971774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374349#discussion_r1919074364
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

Also, lmk if I should do [the fancy stdenv.buildPlatform.canExecute thing](https://github.com/NixOS/nixpkgs/blob/bedcba84aa20c95c7f0afc24606574ee5d13ca6a/pkgs/by-name/ar/argocd/package.nix?plain=1#L60)
