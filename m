From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Wed, 14 Aug 2024 11:32:05 +0000
Message-ID: <324911.rc1716762183@nixpkgs.nixlore.dev>
In-Reply-To: <324911.rc1716749518@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev> <324911.rc1716749518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#discussion_r1716762183
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/xen-dom0.nix b/nixos/modules/virtualisation/xen-dom0.nix
> @@ -224,229 +940,150 @@ in
> [...]
> -      wantedBy = [ "multi-user.target" ];
> -      after = [ "xen-qemu.service" "xen-domains.service" ];
> -      serviceConfig.ExecStart = "${cfg.package}/bin/xenwatchdogd 30 15";
> -      serviceConfig.Type = "forking";
> -      serviceConfig.RestartSec = "1";
> -      serviceConfig.Restart = "on-failure";
> -    };
> +        xendriverdomain.wantedBy = [ "multi-user.target" ];

Hmm. Since it was together with the other dom0 units, I assumed it should be loaded together.

I'll just remove it for now; when we get to the domU module we can look into it again.

> Also not sure exactly how the provided systemd service looks like (probably correct), but I've had to add requires = [ "proc-xen.mount" ] previously.

The included services should just work, as they all have the `proc-xen.mount` and `multi-user.target` attributes set correctly. Unfortunately, I still had to reimplement `proc-xen.mount` manually and set `multi-user.target` to every service.
