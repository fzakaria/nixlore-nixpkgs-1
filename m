From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenvAdapters.extendMkDerivationArgs: move from let-in
Date: Thu, 31 Oct 2024 21:07:25 +0000
Message-ID: <350350.rc1825164744@nixpkgs.nixlore.dev>
In-Reply-To: <350350.patch.3a78ad640d18@nixpkgs.nixlore.dev>
References: <350350@nixpkgs.nixlore.dev> <350350.patch.3a78ad640d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350350#discussion_r1825164744
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -189,13 +196,11 @@ rec {
> [...]
> -    mkDerivationFromStdenv = extendMkDerivationArgs old (_: extraAttrs);
> -  });
> +  addAttrsToDerivation = extraAttrs: extendMkDerivationArgs (_: extraAttrs);
>  
>  
>    /* Use the trace output to report all processed derivations with their
> -     license name.
> +     licen:se name.

Bad find/replace?
