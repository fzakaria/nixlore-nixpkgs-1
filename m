From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmpi: 5.0.6 -> 5.0.7
Date: Sat, 15 Feb 2025 23:45:41 +0000
Message-ID: <382365.rc1957210541@nixpkgs.nixlore.dev>
In-Reply-To: <382365.rc1957199698@nixpkgs.nixlore.dev>
References: <382365@nixpkgs.nixlore.dev> <382365.rc1957199698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382365#discussion_r1957210541
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmpi/package.nix b/pkgs/by-name/op/openmpi/package.nix
> @@ -83,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
>      USER = "nixbld";
>      HOSTNAME = "localhost";
>      SOURCE_DATE_EPOCH = "0";
> +    NIX_CFLAGS_COMPILE = "-Wno-error=int-conversion";
>    };

I got a little tired of adding that comment (nixpkgs is now littered with these compile flag statements). It is needed because of gcc-14, which has turned a bunch of different warnings into errors.
