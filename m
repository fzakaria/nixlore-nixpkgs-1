From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Wed, 09 Jul 2025 09:20:12 +0000
Message-ID: <371092.rc2194511629@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2187029651@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2187029651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2194511629
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
> @@ -86,6 +86,20 @@ self: super: {
> [...]
> +    ] ++ overlays;
> +    crossSystem = {
> +      config = lib.systems.parse.tripleFromSystem (
> +        stdenv.hostPlatform.parsed // { abi = lib.systems.parse.abis.mlibc; }
> +      );
> +    };
> +  };
> +

I've went back and added the examples back in. Currently both pkgsMlibc and the examples are in this PR. I'll get rid of one (or both) of them when a decision is reached — I'm fine with both, I just want to get this into nixpkgs
