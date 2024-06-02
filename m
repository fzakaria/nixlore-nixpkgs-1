From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Sun, 02 Jun 2024 12:13:44 +0000
Message-ID: <287236.rc1623397679@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1623397679
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,518 @@
> [...]
> +                  Port the Netbird client listens on.
>                  '';
>                };
>  
> +              name = mkOption {
> +                type = str;
> +                default = name;
> +                apply = value: "netbird-${value}";

I think it would be better style to force the prefix in the relevant locations, otherwise `/var/lib/${cfg.name}` will always look problematic since it implies any name is possible.
