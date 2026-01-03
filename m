From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-mktxp-exporter NixOS module init + mktxp bump
Date: Sat, 03 Jan 2026 22:55:45 +0000
Message-ID: <422550.rc2659197138@nixpkgs.nixlore.dev>
In-Reply-To: <422550.rc2659157084@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev> <422550.rc2659157084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550#discussion_r2659197138
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix b/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix
> @@ -0,0 +1,586 @@
> [...]
> +
> +  };
> +
> +  serviceOpts = {
> +    # NOTE: mktxp unfortunately does not support passing a custom
> +    # configuration file or a custom config directory, it always reads what is
> +    # present in $HOME/mktxp/mktxp.conf, so we populate a dynamics user's
> +    # home directory with a symlink to the pure store configuration file.

It seems like they added this support in 1.2.16 (https://github.com/akpw/mktxp/releases/tag/v1.2.16), up until recently this flag was present, but wasn't doing anything and `$HOME/mktxp/mktxp.conf` was used forcefully, hence my comment. I will try to bump this again and clean it up, hopefully for the last time :pray:
