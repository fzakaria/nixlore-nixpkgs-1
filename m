From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Sat, 05 Oct 2024 18:04:12 +0000
Message-ID: <336849.rc1788655025@nixpkgs.nixlore.dev>
In-Reply-To: <336849.patch.16ca4e3f447f@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.patch.16ca4e3f447f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1788655025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pid-fan-controller.nix b/nixos/modules/services/hardware/pid-fan-controller.nix
> @@ -0,0 +1,189 @@
> [...]
> +      unitConfig = {
> +        StopWhenUnneeded = "yes";
> +      };
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = true;
> +        ExecStart = [ "${config.systemd.package}/bin/systemctl stop pid-fan-controller.service" ];
> +        ExecStop = [ "${config.systemd.package}/bin/systemctl restart pid-fan-controller.service" ];

```suggestion
        ExecStart = [ "systemctl stop pid-fan-controller.service" ];
        ExecStop = [ "systemctl restart pid-fan-controller.service" ];
```
systemctl should already be in PATH of the unit by default
