From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: add armv7l support
Date: Thu, 19 Sep 2024 20:45:54 +0000
Message-ID: <343116.rc1767570221@nixpkgs.nixlore.dev>
In-Reply-To: <343116.patch.2a56ee551cb8@nixpkgs.nixlore.dev>
References: <343116@nixpkgs.nixlore.dev> <343116.patch.2a56ee551cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343116#discussion_r1767570221
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
> @@ -20,9 +20,12 @@ stdenv.mkDerivation rec {
> [...]
> -  } else fetchurl {
> +  } else if stdenv.isx86_64 then fetchurl {
>      url = "https://github.com/koreader/koreader/releases/download/v${version}/koreader-${version}-amd64.deb";
>      hash = "sha256-hqJRZDZqzPNLK/8Bb+Oay70JqKAMKB0Epbbzeu5npLw=";
> +  } else fetchurl {
> +    url = "https://github.com/koreader/koreader/releases/download/v${version}/koreader-${version}-armhf.deb";
> +    hash = "sha256-LgeWQcHm5Qq/7MUuidjily0WsOFZAWGWeO52jNHWKMw=";
>    };

Can you change this in to a thing like this
https://github.com/NixOS/nixpkgs/blob/8ce34b38ecba5be44fe665c6e779beadc1eae2d3/pkgs/by-name/ut/ut1999/package.nix#L53
