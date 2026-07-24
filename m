From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mullvad-vpn: build from source, inherit mullvad version
Date: Fri, 24 Jul 2026 10:29:42 +0000
Message-ID: <414831.rc3644695494@nixpkgs.nixlore.dev>
In-Reply-To: <414831.rc3644550942@nixpkgs.nixlore.dev>
References: <414831@nixpkgs.nixlore.dev> <414831.rc3644550942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414831#discussion_r3644695494
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mullvad-vpn.nix b/nixos/modules/services/networking/mullvad-vpn.nix
> @@ -5,103 +5,114 @@
> [...]
> +          ++ optional config.networking.resolvconf.enable config.networking.resolvconf.package;
> +        startLimitBurst = 5;
> +        startLimitIntervalSec = 20;
> +        serviceConfig = {
> +          ExecStart = "${getExe' cfg.package "mullvad-daemon"} -v --disable-stdout-timestamps";
> +          Restart = "always";
> +          RestartSec = 1;
> +        };

Wonderful. We can drop iproute2 with whatever update removes it upstream. I'll add a comment.
