From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.containers-unicode-symbols, haskellPackages.numerals-base: unbreak
Date: Sat, 24 Feb 2024 21:34:06 +0000
Message-ID: <289469.rc1501701093@nixpkgs.nixlore.dev>
In-Reply-To: <289469.rc1493268822@nixpkgs.nixlore.dev>
References: <289469@nixpkgs.nixlore.dev> <289469.rc1493268822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289469#discussion_r1501701093
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -309,6 +309,18 @@ self: super: {
> [...]
> +    postPatch = ''
> +      substituteInPlace containers-unicode-symbols.cabal \
> +        --replace 'containers >= 0.5 && < 0.6.5' 'containers'
> +    '';
> +  } super.containers-unicode-symbols;
> +
> +  # Test file not included on hackage
> +  numerals-base = dontCheck (doJailbreak super.numerals-base);

It's marked as deprecated in favor of `numerals` and not updated for 11 years so doubt there's a point
