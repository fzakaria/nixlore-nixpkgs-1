From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghcWithHoogle: add `passthru.hoogle`
Date: Thu, 01 May 2025 23:26:48 +0000
Message-ID: <403488.rc2070923717@nixpkgs.nixlore.dev>
In-Reply-To: <403488.patch.03c44317c8ee@nixpkgs.nixlore.dev>
References: <403488@nixpkgs.nixlore.dev> <403488.patch.03c44317c8ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403488#discussion_r2070923717
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -47,9 +47,9 @@ selectPackages:
> [...]
>    inherit (haskellPackages) llvmPackages ghc;
>  
> -  packages =
> -    selectPackages haskellPackages
> -    ++ lib.optional withHoogle (hoogleWithPackages selectPackages);
> +  hoogleWithPackages' = if withHoogle then hoogleWithPackages selectPackages else null;
> +
> +  packages = selectPackages haskellPackages ++ [ hoogleWithPackages' ];

It's a little bit weird to emit a null into the packages list, and I am not sure it is tolerated by every user. I know it is normally tolerated though, so it's probably fine.
