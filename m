From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.stan: don't use directory-ospath-streaming
Date: Sat, 21 Jun 2025 11:56:47 +0000
Message-ID: <418716.rc2160017766@nixpkgs.nixlore.dev>
In-Reply-To: <418716.patch.f105d662f963@nixpkgs.nixlore.dev>
References: <418716@nixpkgs.nixlore.dev> <418716.patch.f105d662f963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418716#discussion_r2160017766
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
> @@ -139,6 +139,12 @@ self: super: {
> [...]
>      ;
>  
> +  # directory-ospath-streaming requires the ospath API in core packages
> +  # filepath, directory and unix.
> +  stan = super.stan.override {
> +    directory-ospath-streaming = null;
> +  };
> +

For my own understanding, this works because of the automatic flag, right?

https://github.com/kowainik/stan/blob/ea15defed43ce64d8a925754d9764438f84c290d/stan.cabal#L34-L38
