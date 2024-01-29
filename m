From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 13:07:40 +0000
Message-ID: <283768.rc1469567728@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.3a4131d9087e@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.3a4131d9087e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469567728
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netmaker/netmaker.nix b/nixos/modules/services/networking/netmaker/netmaker.nix
> @@ -0,0 +1,787 @@
> [...]
> +    dataDir = lib.mkOption {
> +      type = with lib.types; path;
> +      default = "/var/lib/netmaker";
> +      description = lib.mdDoc ''
> +        Netmaker data directory, currently simply a working directory the server is running in.
> +        It contains following known directories and files:
> +        - `data/netmaker.db` - sqlite database file
> +        - `data/netmaker.log.YYYY-MM-DD` - Netmaker server log files

log files really belong under /var/log/netmaker
