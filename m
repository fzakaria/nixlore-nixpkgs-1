From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-net-utils: init at 2.5.4
Date: Tue, 19 Nov 2024 11:27:09 +0000
Message-ID: <355111.rc1848172577@nixpkgs.nixlore.dev>
In-Reply-To: <355111.rc1837045051@nixpkgs.nixlore.dev>
References: <355111@nixpkgs.nixlore.dev> <355111.rc1837045051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355111#discussion_r1848172577
X-GitHub-Login: arianvp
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

Instead of systemctl start/enable, they could use https://www.freedesktop.org/software/systemd/man/latest/systemd.device.html#SYSTEMD_WANTS= in the udev rule.

But i think this has the downside it will never stop the unit. Only start .

So they probably still want `systemctl start`
