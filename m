From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {ghc,haskellPackages}: first pass at working on FreeBSD
Date: Sun, 21 Jul 2024 04:11:44 +0000
Message-ID: <328785.rc1685633665@nixpkgs.nixlore.dev>
In-Reply-To: <328785.patch.98bda2c87f30@nixpkgs.nixlore.dev>
References: <328785@nixpkgs.nixlore.dev> <328785.patch.98bda2c87f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328785#discussion_r1685633665
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-freebsd.nix b/pkgs/development/haskell-modules/configuration-freebsd.nix
> @@ -0,0 +1,13 @@
> [...]
> +let
> +  inherit (pkgs) lib darwin;
> +in
> +
> +with haskellLib;
> +
> +self: super: ({
> +  time-compat = dontCheck super.time-compat;

Could you leave a comment here why this needs `dontCheck`?  Ideally also link to an issue filed on the upstream repo.
