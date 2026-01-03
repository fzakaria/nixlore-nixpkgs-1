From: "iliakonnov" <iliakonnov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-mktxp-exporter NixOS module init + mktxp bump
Date: Sat, 03 Jan 2026 21:21:31 +0000
Message-ID: <422550.rc2659157084@nixpkgs.nixlore.dev>
In-Reply-To: <422550.patch.ae74d48e5ea2@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev> <422550.patch.ae74d48e5ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550#discussion_r2659157084
X-GitHub-Login: iliakonnov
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

It looks like specifying custom config directory is possible with `--cfg-dir` flag.

From [README](https://github.com/akpw/mktxp/blob/main/README.md?plain=1#L181-L183):
```
# Run with dedicated config directory
docker run -v "$(pwd)/mktxp-config:/etc/mktxp" -p 49090:49090 -it --rm \
  ghcr.io/akpw/mktxp:main mktxp --cfg-dir /etc/mktxp export
```

However, mktxp creates an `_mktxp.conf` in this directory, so I don't think we can place config directory in Nix store directly.
