From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] asusd: Support for multiple aura device configs
Date: Mon, 23 Dec 2024 16:42:01 +0000
Message-ID: <348226.rc1895941766@nixpkgs.nixlore.dev>
In-Reply-To: <348226.rc1895395463@nixpkgs.nixlore.dev>
References: <348226@nixpkgs.nixlore.dev> <348226.rc1895395463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348226#discussion_r1895941766
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/asusd.nix b/nixos/modules/services/hardware/asusd.nix
> @@ -86,19 +124,30 @@ in
> [...]
> -            mode = "0644";
> -          };
> +          lib.mkIf (cfg != null) (
> +            {
> +              mode = "0644";
> +            }
> +            // (
> +              if builtins.isString cfg then

Done
