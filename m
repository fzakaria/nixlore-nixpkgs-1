From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sun, 06 Jul 2025 14:46:07 +0000
Message-ID: <371092.rc2188365704@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2187029651@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2187029651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2188365704
X-GitHub-Login: RossComputerGuy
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

We can add more, however we want to remember to limit it's usage within nixpkgs since we will be disabling variants in CI.
