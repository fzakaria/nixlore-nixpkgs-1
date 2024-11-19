From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-net-utils: init at 2.5.4
Date: Tue, 19 Nov 2024 04:36:35 +0000
Message-ID: <355111.rc1847628219@nixpkgs.nixlore.dev>
In-Reply-To: <355111.rc1837045051@nixpkgs.nixlore.dev>
References: <355111@nixpkgs.nixlore.dev> <355111.rc1837045051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355111#discussion_r1847628219
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/amazon-ec2-net-utils.nix b/nixos/modules/services/networking/amazon-ec2-net-utils.nix
> @@ -0,0 +1,80 @@
> [...]
> +          };
> +
> +          "policy-routes@" = {
> +            description = "Set up policy routes for %I";
> +            startLimitIntervalSec = 10;
> +            startLimitBurst = 5;
> +            wants = [ "refresh-policy-routes@%i.timer" ];
> +            # TODO: Need [Install] for Also = "refresh-policy-routes@%i.timer". systemd.services.<name> has no installConfig attribute.

There's an issue upstream saying they should be using systemd presets instead of making the udev rules enable/disable systemd units directly.

https://github.com/amazonlinux/amazon-ec2-net-utils/issues/102

Granted, that's still using enable/disable instead of start/stop.

Unfortunately, this isn't the first time we've had to deal with some...interesting things from Amazon-provided packages.

For example, the Amazon CloudWatch Agent has a systemd unit which runs an entrypoint shim that changes the user if needed and spawns the actual agent (whose install path is hardcoded in the Go code for the entrypoint shim) as a subprocess afterwards. I've had to rewrite their systemd unit there.

https://github.com/NixOS/nixpkgs/pull/337212#issuecomment-2311129787
