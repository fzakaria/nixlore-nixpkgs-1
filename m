From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pid-fan-controller: init at 0.1.1, nixos/pid-fan-controller: init
Date: Sun, 10 Nov 2024 09:38:04 +0000
Message-ID: <336849.rc1835640504@nixpkgs.nixlore.dev>
In-Reply-To: <336849.rc1835639069@nixpkgs.nixlore.dev>
References: <336849@nixpkgs.nixlore.dev> <336849.rc1835639069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336849#discussion_r1835640504
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pid-fan-controller.nix b/nixos/modules/services/hardware/pid-fan-controller.nix
> @@ -0,0 +1,188 @@
> [...]
> +      unitConfig = {
> +        StopWhenUnneeded = "yes";
> +      };
> +      serviceConfig = {
> +        Type = "oneshot";
> +        RemainAfterExit = true;
> +        ExecStart = [ "systemctl stop pid-fan-controller.service" ];
> +        ExecStop = [ "systemctl restart pid-fan-controller.service" ];

I initialy had a absolute path (via `systemd.package`), SuperSandro pointed out that `systemd` is already in `PATH`, so i don't really see the benefit of pointing to the symlink.
