From: "tsandrini" <tsandrini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-mktxp-exporter NixOS module init + mktxp bump
Date: Mon, 10 Nov 2025 10:11:16 +0000
Message-ID: <422550.rc2509720738@nixpkgs.nixlore.dev>
In-Reply-To: <422550.rc2508402975@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev> <422550.rc2508402975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550#discussion_r2509720738
X-GitHub-Login: tsandrini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix b/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix
> @@ -0,0 +1,586 @@
> [...]
> +      cfg.configFile
> +    else
> +      let
> +        mktxpSettings = {
> +          MKTXP.listen = "${cfg.listenAddress}:${toString cfg.port}";
> +        };
> +        merged = recursiveUpdate mktxpSettings cfg.settings;
> +      in

The idea is that the structure mimics the evaluation tree of the final configuration file and you can easily see how it gets created but I don't mind changing it :thinking:  It could also be rewritten into something like this

```nix
  configFile =
    if cfg.configFile != null then
      cfg.configFile
    else
      settingsFormat.generate "mktxp.conf" (
        recursiveUpdate {
          MKTXP.listen = "${cfg.listenAddress}:${toString cfg.port}";
        } cfg.settings
      );
```

But yeah, I don't know. I think going forwards `MKTXP.listen` will probably be the only parameter that needs to be handled like this, so we can even shorten it I guess.

I honestly don't have strong opinions about this, I am fine with all of these options and will gladly change it TwT

**NOTE**: Just as an additional explanation, prometheus exporter modules have some default structure with some predefined options, two of those being `listenAddress` and `port`, which is why they are not included in `settings`.
