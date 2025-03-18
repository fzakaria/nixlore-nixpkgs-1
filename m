From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fanctrl: init at 1.0.3; add nixos module
Date: Tue, 18 Mar 2025 12:38:29 +0000
Message-ID: <388514.rc2000953876@nixpkgs.nixlore.dev>
In-Reply-To: <388514@nixpkgs.nixlore.dev>
References: <388514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388514#discussion_r2000953876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fw-fanctrl.nix b/nixos/modules/services/hardware/fw-fanctrl.nix
> @@ -0,0 +1,129 @@
> [...]
> +    systemd.services.fw-fanctrl = {
> +      description = "Framework Fan Controller";
> +      after = [ "multi-user.target" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        Restart = "always";
> +        ExecStart = "${pkgs.fw-fanctrl}/bin/fw-fanctrl --output-format \"JSON\" run --config \"/etc/fw-fanctrl/config.json\" --silent ${lib.strings.optionalString cfg.disableBatteryTempCheck "--no-battery-sensors"}";
> +        ExecStopPost = "${pkgs.fw-ectool}/bin/ectool autofanctrl";

```suggestion
        ExecStart = "${lib.getExe pkgs.fw-fanctrl} --output-format JSON run --config /etc/fw-fanctrl/config.json --silent ${lib.optionalString cfg.disableBatteryTempCheck "--no-battery-sensors"}";
        ExecStopPost = "${lib.getExe pkgs.fw-ectool} autofanctrl";
```
