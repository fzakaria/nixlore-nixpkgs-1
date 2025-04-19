From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix eval error `option accessed but not defined`
Date: Sat, 19 Apr 2025 05:56:30 +0000
Message-ID: <399966.rc2051403929@nixpkgs.nixlore.dev>
In-Reply-To: <399966.rc2051403137@nixpkgs.nixlore.dev>
References: <399966@nixpkgs.nixlore.dev> <399966.rc2051403137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399966#discussion_r2051403929
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -153,9 +153,7 @@ in
>        ];
>  
>        etc = {
> -        "direnv/direnv.toml".source = lib.mkIf (cfg.settings != { }) (
> -          format.generate "direnv.toml" cfg.settings
> -        );
> +        "direnv/direnv.toml".source = format.generate "direnv.toml" cfg.settings;

Np, might need to apply a format too. I just did this in browser manually
