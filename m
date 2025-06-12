From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: fix build in CI
Date: Thu, 12 Jun 2025 13:45:59 +0000
Message-ID: <415719.rc2142794015@nixpkgs.nixlore.dev>
In-Reply-To: <415719.rc2139446424@nixpkgs.nixlore.dev>
References: <415719@nixpkgs.nixlore.dev> <415719.rc2139446424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415719#discussion_r2142794015
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -15,32 +47,33 @@ let
> [...]
> -          nonEmptyListOf
> -          nullOr
> -          oneOf
> -          path
> -          str
> -          ;
> -      };
> +  allowAliases = pkgs.config.allowAliases or false;

Just to follow up on this, the underlying issue is that the `pkgs` used when evaluating modules for documentation is not a full nixpkgs instance, but is instead the result of evaluating `pkgs-lib`:

https://github.com/NixOS/nixpkgs/blob/fb85ed7c88f2b9eb61298d3cd2869d7c7410bbdd/nixos/lib/eval-cacheable-options.nix#L15-L18

That's why we don't have access to `pkgs.config`, because the `pkgs` supplied to pkgs-lib is `null` in this case.
