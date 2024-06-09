From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Sun, 09 Jun 2024 21:27:28 +0000
Message-ID: <311811.rc1632395543@nixpkgs.nixlore.dev>
In-Reply-To: <311811.patch.8f413d8a44d7@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.patch.8f413d8a44d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1632395543
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
> @@ -30,7 +30,9 @@ let
>          priority = 10;
>          platforms = platforms.${stdenv.hostPlatform.parsed.kernel.name} or platforms.all;
>        };
> -      passthru = { inherit provider; };
> +      passthru = { inherit provider; } // lib.optionalAttrs (builtins.hasAttr "binlore" providers) {

I wonder how compatible the different providers are. I can imagine GNU adding some extra flags. But we can probably handle that if this becomes a problem.
