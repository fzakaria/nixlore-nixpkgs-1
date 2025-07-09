From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Wed, 09 Jul 2025 09:44:23 +0000
Message-ID: <371092.rc2194566423@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2187029651@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2187029651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2194566423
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

> Oh I didn't realise it was for cross. In that case yes, I don't think it should be a variant, because it'd be very confusing for pkgsMusl to be native and pkgsMlibc to be cross.

It's for cross until mlibc is bootstrappable (it supports everything needed to bootstrap already but many packages have failing tests due to slight incompatabilities, which I'm working on to improve). My goal is to make it bootstrappable (without turning off tests in hundreds of packages) before 2026 (not necessarily 25.11). If that's the only thing preventing pkgsMlibc, I can add that  when it can be made native
