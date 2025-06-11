From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: fix build in CI
Date: Wed, 11 Jun 2025 08:45:29 +0000
Message-ID: <415719.rc2139564031@nixpkgs.nixlore.dev>
In-Reply-To: <415719.rc2139446424@nixpkgs.nixlore.dev>
References: <415719@nixpkgs.nixlore.dev> <415719.rc2139446424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415719#discussion_r2139564031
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

I can confirm without this change the NixOS manual fails, and with it it builds successfully. The nixpkgs manual is unaffected and builds either way.

I'm still looking into the underlying issue which I suspect is related to: https://github.com/NixOS/nixpkgs/blob/d6a5810feb1772e665138ba97ecf1ff033e7feb6/nixos/modules/misc/documentation.nix#L75-L106

, but I don't see any reason to block this PR on that.

Maybe we should add a comment though, because it is unusual to need an `or` fallback when reading `pkgs.config`, IIUC.
