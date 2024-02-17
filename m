From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.containers-unicode-symbols, haskellPackages.numerals-base: unbreak
Date: Sat, 17 Feb 2024 08:26:43 +0000
Message-ID: <289469.rc1493268822@nixpkgs.nixlore.dev>
In-Reply-To: <289469.patch.37491e71bad1@nixpkgs.nixlore.dev>
References: <289469@nixpkgs.nixlore.dev> <289469.patch.37491e71bad1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289469#discussion_r1493268822
X-GitHub-Login: cdepillabout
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

Would you be able to file an issue (or even better, a PR) for this upstream, and link to it here in this comment?
