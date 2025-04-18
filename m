From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix silent option
Date: Fri, 18 Apr 2025 15:54:19 +0000
Message-ID: <398717.rc2050802211@nixpkgs.nixlore.dev>
In-Reply-To: <398717.rc2043364369@nixpkgs.nixlore.dev>
References: <398717@nixpkgs.nixlore.dev> <398717.rc2043364369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398717#discussion_r2050802211
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -119,18 +142,19 @@ in
> [...]
> +            rm -rf "$out/share/fish"
>            '';
>          })
>        ];
>  
> -      variables = {
> -        DIRENV_CONFIG = "/etc/direnv";
> -        DIRENV_LOG_FORMAT = lib.mkIf cfg.silent "";

Well, thought it was related to `nix-direnv`... guess it's not. It ended up being a much dumber PEBKAC issue.. I had a typo in the code I was using to test it...
