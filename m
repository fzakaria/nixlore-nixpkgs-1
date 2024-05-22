From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/aide: init module
Date: Wed, 22 May 2024 05:38:16 +0000
Message-ID: <269375.rc1609287342@nixpkgs.nixlore.dev>
In-Reply-To: <269375.patch.cdc64bb9174d@nixpkgs.nixlore.dev>
References: <269375@nixpkgs.nixlore.dev> <269375.patch.cdc64bb9174d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269375#discussion_r1609287342
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/aide.nix b/nixos/modules/services/security/aide.nix
> @@ -0,0 +1,145 @@
> [...]
> +let
> +  cfg = config.services.aide;
> +  configFile = pkgs.writeText "aide.conf" ''
> +    # The location of the database
> +    database=${cfg.database_url}
> +
> +    # The location of the log file
> +    log_file=/var/log/aide/aide.log

I can't find the log_file option in the manpage, trying to evaluate the configuration with this option results in an error (unknown config option: 'log_file'), should this maybe be [`report_url`](https://github.com/aide/aide/blob/v0.18.x/doc/aide.conf.5#L171)?
