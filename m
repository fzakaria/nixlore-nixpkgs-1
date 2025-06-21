From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.stan: don't use directory-ospath-streaming
Date: Sat, 21 Jun 2025 11:59:53 +0000
Message-ID: <418716.rc2160018341@nixpkgs.nixlore.dev>
In-Reply-To: <418716.rc2160017766@nixpkgs.nixlore.dev>
References: <418716@nixpkgs.nixlore.dev> <418716.rc2160017766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418716#discussion_r2160018341
X-GitHub-Login: sternenseemann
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

Exactly.
