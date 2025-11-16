From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-mktxp-exporter NixOS module init + mktxp bump
Date: Sun, 16 Nov 2025 08:40:14 +0000
Message-ID: <422550.rc2531753110@nixpkgs.nixlore.dev>
In-Reply-To: <422550.patch.ae74d48e5ea2@nixpkgs.nixlore.dev>
References: <422550@nixpkgs.nixlore.dev> <422550.patch.ae74d48e5ea2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422550#discussion_r2531753110
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix b/nixos/modules/services/monitoring/prometheus/exporters/mktxp.nix
> @@ -0,0 +1,586 @@
> [...]
> +      mkdir -p "$HOME/mktxp"
> +      ln -sf "${configFile}" "$HOME/mktxp/mktxp.conf"
> +    '';
> +    serviceConfig = {
> +      DynamicUser = true;
> +      RuntimeDirectory = "mktxp";
> +      ExecStart = "${getExe cfg.package} export ${escapeShellArgs cfg.extraFlags}";
> +    };

Maybe it would be possible to get rid of the prestart bash wrapper with an extra `RuntimeDirectory` and a bind mount?

```suggestion
    environment.HOME = "/run/mktxp/";
    serviceConfig = {
      DynamicUser = true;
      RuntimeDirectory = [
        "mktxp"
        "mktxp/mktxp"
      ];
      ExecStart = "${getExe cfg.package} export ${escapeShellArgs cfg.extraFlags}";
      BindReadOnlyMounts = [ "${configFile}:/run/mktxp/mktxp/mktxp.conf" ];
    };
```
