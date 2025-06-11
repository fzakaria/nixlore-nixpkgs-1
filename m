From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: fix build in CI
Date: Wed, 11 Jun 2025 08:00:10 +0000
Message-ID: <415719.rc2139473422@nixpkgs.nixlore.dev>
In-Reply-To: <415719.rc2139446424@nixpkgs.nixlore.dev>
References: <415719@nixpkgs.nixlore.dev> <415719.rc2139446424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415719#discussion_r2139473422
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

Does the NixOS manual replace `pkgs` with a stub? That may be where the core of the issue is. I'm just waking up and am reviewing from my phone, but I can look into it properly shortly.
