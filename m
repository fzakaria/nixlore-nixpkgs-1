From: "poperigby" <poperigby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/scrutiny: enable collector by default if scrutiny is enabled
Date: Mon, 22 Jul 2024 05:20:21 +0000
Message-ID: <329069.rc1685978695@nixpkgs.nixlore.dev>
In-Reply-To: <329069.rc1685971230@nixpkgs.nixlore.dev>
References: <329069@nixpkgs.nixlore.dev> <329069.rc1685971230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329069#discussion_r1685978695
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/scrutiny.nix b/nixos/modules/services/monitoring/scrutiny.nix
> @@ -110,7 +110,11 @@ in
> [...]
>  
>        collector = {
> -        enable = mkEnableOption "the Scrutiny metrics collector";
> +        enable = lib.mkOption {
> +          type = bool;
> +          default = cfg.enable;
> +          description = "Enable the Scrutiny metrics collector";
> +        };

Oh that's interesting. I haven't seen the double slash before. What does it do exactly? Allow you to modify the generated set?
