From: "anton-dessiatov" <anton-dessiatov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: add completions
Date: Tue, 21 Jan 2025 10:46:18 +0000
Message-ID: <374349.rc1923493372@nixpkgs.nixlore.dev>
In-Reply-To: <374349.rc1918971774@nixpkgs.nixlore.dev>
References: <374349@nixpkgs.nixlore.dev> <374349.rc1918971774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374349#discussion_r1923493372
X-GitHub-Login: anton-dessiatov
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

I think that's perfectly fine. As for the `canExecute` thing - I cannot imagine this to not be true for any platform one would run `tilt` at, so I think it's good as it is.
