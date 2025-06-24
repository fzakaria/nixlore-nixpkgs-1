From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Tue, 24 Jun 2025 18:04:23 +0000
Message-ID: <388514.rc2164605420@nixpkgs.nixlore.dev>
In-Reply-To: <388514.patch.cfe95170f104@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev> <388514.patch.cfe95170f104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2164605420
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/fw-fanctrl.nix b/nixos/modules/hardware/fw-fanctrl.nix
> @@ -0,0 +1,128 @@
> [...]
> +    systemd.services.fw-fanctrl = {
> +      path = [ pkgs.fw-ectool ];
> +      description = "Framework Fan Controller";
> +      after = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        Restart = "always";
> +        ExecStart = "${lib.getExe pkgs.fw-fanctrl} --output-format JSON run --config /etc/fw-fanctrl/config.json --silent ${lib.optionalString cfg.disableBatteryTempCheck "--no-battery-sensors"}";

```suggestion
        ExecStart = let
          configFile = if cfg.config == { } then "${pkgs.fw-fanctrl}/share/fw-fanctrl/config.json" else writeText "fw-fanctrl-config.json" (builtins.toJSON cfg.config);
        in "${lib.getExe pkgs.fw-fanctrl} --output-format JSON run --config ${configFile} --silent ${lib.optionalString cfg.disableBatteryTempCheck "--no-battery-sensors"}";
```
