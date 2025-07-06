From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sun, 06 Jul 2025 19:09:09 +0000
Message-ID: <371092.rc2188521107@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2187029651@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2187029651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2188521107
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

I dislike examples not because it doesn't work well or anything, but because there's no consistency there and everything appears to be gnu-, linux-, and a little x86_64-centric. if it was just triples and doubles I'd prefer adding to examples rather than creating a new package set/variant. package sets and variants being composable kinda makes them more consistent IMO
