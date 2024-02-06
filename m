From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: add support for XDP setups
Date: Tue, 06 Feb 2024 12:40:08 +0000
Message-ID: <286596.rc1479711708@nixpkgs.nixlore.dev>
In-Reply-To: <286596.patch.ec89463a6112@nixpkgs.nixlore.dev>
References: <286596@nixpkgs.nixlore.dev> <286596.patch.ec89463a6112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286596#discussion_r1479711708
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -103,6 +103,9 @@ let
>  
>    in result;
>  
> +  # Toggle for Express Data Path config knobs
> +  withXDP = cfg.settings ? xdp;

This could be made an option on the module, where this value becomes the default. I don't think the file based configuration approach is going away anytime soon.
