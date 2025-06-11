From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: fix build in CI
Date: Wed, 11 Jun 2025 07:46:15 +0000
Message-ID: <415719.rc2139446424@nixpkgs.nixlore.dev>
In-Reply-To: <415719.patch.a822df313f4d@nixpkgs.nixlore.dev>
References: <415719@nixpkgs.nixlore.dev> <415719.patch.a822df313f4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415719#discussion_r2139446424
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

`pkgs.config` is written by the module system and `allowAliases` is a module option. So I didn't think it was possible for it to be missing. In which scenario do we need the `or false`?
