From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: create lpadmin group and add it SystemGroups
Date: Wed, 25 Jun 2025 08:02:54 +0000
Message-ID: <419233.rc2166068862@nixpkgs.nixlore.dev>
In-Reply-To: <419233.rc2163814218@nixpkgs.nixlore.dev>
References: <419233@nixpkgs.nixlore.dev> <419233.rc2163814218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419233#discussion_r2166068862
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -71,7 +71,7 @@ let
>      };
>  
>    cupsFilesFile = writeConf "cups-files.conf" ''
> -    SystemGroup root wheel
> +    SystemGroup root wheel ${lib.optionalString (cfg.extraSystemGroup != null) cfg.extraSystemGroup}

I'd be okay with that, as well. But I think being able to express this in Nix lang is also a nice feature:
https://github.com/mightyiam/infra/blob/6653ef07382baa41fb3a6df8c12481f725db5131/modules/wife/wife.nix#L9

What do you think?
