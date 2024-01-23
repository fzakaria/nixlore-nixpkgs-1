From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-pve-exporter: 2.3.0 -> 3.2.1
Date: Tue, 23 Jan 2024 02:58:51 +0000
Message-ID: <282963.rc1462669947@nixpkgs.nixlore.dev>
In-Reply-To: <282963.patch.dde72e969eed@nixpkgs.nixlore.dev>
References: <282963@nixpkgs.nixlore.dev> <282963.patch.dde72e969eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282963#discussion_r1462669947
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/pve.nix b/nixos/modules/services/monitoring/prometheus/exporters/pve.nix
> @@ -45,6 +45,26 @@ in
> [...]
>      };
>  
> +    server = {
> +      keyFile = mkOption {
> +        type = with types; nullOr path;
> +        default = null;
> +        example = "/var/lib/prometheus-pve-exporter/privkey.key";
> +        description = lib.mdDoc ''

https://github.com/NixOS/nixpkgs/blob/0e0b16295676114d2994db7f620b52d7958dc33c/lib/options.nix#L387

not a blocker to merge, but `lib.mdDoc` is not needed anymore. I think it was used just for the transition from docbook to md.
