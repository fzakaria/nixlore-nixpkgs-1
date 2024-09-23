From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Mon, 23 Sep 2024 12:08:29 +0000
Message-ID: <336849.rc1771283325@nixpkgs.nixlore.dev>
In-Reply-To: <336849.rc1771279897@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.rc1771279897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1771283325
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pid-fan-controller.nix b/nixos/modules/services/hardware/pid-fan-controller.nix
> @@ -0,0 +1,192 @@
> [...]
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = true;
> +        ExecStart = [ "${config.systemd.package}/bin/systemctl stop pid-fan-controller.service" ];
> +        ExecStop = [ "${config.systemd.package}/bin/systemctl restart pid-fan-controller.service" ];
> +      };
> +    };
> +    meta.maintainers = with lib.maintainers; [ zimward ];

yeah i noticed, but it is seemingly possible as `nixd` suggested it.
