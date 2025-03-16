From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: add completions
Date: Sun, 16 Mar 2025 13:43:20 +0000
Message-ID: <374349.rc1997621424@nixpkgs.nixlore.dev>
In-Reply-To: <374349.patch.6b04132c51af@nixpkgs.nixlore.dev>
References: <374349@nixpkgs.nixlore.dev> <374349.patch.6b04132c51af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374349#discussion_r1997621424
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tilt/binary.nix b/pkgs/by-name/ti/tilt/binary.nix
> @@ -33,4 +37,14 @@ buildGoModule rec {
> [...]
>      maintainers = with lib.maintainers; [ anton-dessiatov ];
>    };
> -}
> +}).overrideAttrs
> +  (old: {
> +    postInstall =
> +      (old.postInstall or "")
> +      + ''

This should be conditional as mentioned above, and be included in the package definition above.
