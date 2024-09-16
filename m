From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Mon, 16 Sep 2024 21:30:21 +0000
Message-ID: <336849.rc1761988626@nixpkgs.nixlore.dev>
In-Reply-To: <336849.rc1761408813@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.rc1761408813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1761988626
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pid-fan-controller.nix b/nixos/modules/services/hardware/pid-fan-controller.nix
> @@ -0,0 +1,182 @@
> [...]
> +      unitConfig = {
> +        StopWhenUnneeded = "yes";
> +      };
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = true;
> +        ExecStart = [ "${pkgs.systemd}/bin/systemctl stop pid-fan-controller.service" ];
> +        ExecStop = [ "${pkgs.systemd}/bin/systemctl restart pid-fan-controller.service" ];

IIRC Exec* only accepts an absolute path, but using `config.systemd.package` is definitely the right way to do this.
