From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Hetzner Cloud image builder
Date: Wed, 22 Jan 2025 08:52:13 +0000
Message-ID: <375551.rc1924933699@nixpkgs.nixlore.dev>
In-Reply-To: <375551.rc1924455847@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev> <375551.rc1924455847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551#discussion_r1924933699
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/hcloud-config.nix b/nixos/modules/virtualisation/hcloud-config.nix
> @@ -0,0 +1,131 @@
> [...]
> +    ];
> +
> +    # Generate network configuration for systemd-networkd.
> +    networking.useNetworkd = true;
> +    networking.useDHCP = false;
> +    systemd.services.systemd-network-generator-hcloud = {
> +      wantedBy = [ "systemd-networkd.service" ];
> +      # Per: https://github.com/stephank/systemd-network-generator-hcloud/blob/main/systemd-network-generator-hcloud.service.in

I wasn't aware this was possible. I hope I did it as intended.

Notably, I still had to set `systemd.targets.sysinit.wants`, despite the `WantedBy` in the service file. I'm not sure why it doesn't pick that up.
