From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-mktxp-exporter NixOS module init + mktxp bump
Date: Wed, 01 Oct 2025 16:04:13 +0000
Message-ID: <422550.rc2395126388@nixpkgs.nixlore.dev>
In-Reply-To: <422550.patch.ae74d48e5ea2@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev> <422550.patch.ae74d48e5ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550#discussion_r2395126388
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix b/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix
> @@ -0,0 +1,236 @@
> [...]
> +    # The `mktxp` CLI requires `which` to properly initialize
> +    # https://github.com/akpw/mktxp/blob/f2299ee5c264bb1a3d1d2bb781a4e63495e9c641/mktxp/cli/options.py#L233
> +    path = [ pkgs.which ];
> +
> +    # NOTE: mktxp unfortunately does not support passing a custom
> +    # configuration file or a custom config directory, it always reads what is
> +    # present in $HOME/mktxp/mktxp.conf, so we populate a dynamics user's
> +    # home directory with a symlink to the pure store configuration file.

I think it might be possible to simplify this a lot if you were to bindmount (see [`systemd.exec(5)`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#BindPaths=)) a derivation over the directory where it looks for config.
