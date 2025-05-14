From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Wed, 14 May 2025 07:43:27 +0000
Message-ID: <406725.rc2088288274@nixpkgs.nixlore.dev>
In-Reply-To: <406725.patch.f65e0d1c5f59@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.patch.f65e0d1c5f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2088288274
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,66 @@
> [...]
> +      ]
> +      ++ [ nordvpnPkg ];
> +    systemd.services.nordvpnd = {
> +      after = [ "network-online.target" ];
> +      description = "NordVPN daemon.";
> +      name = "nordvpnd.service";
> +      serviceConfig = {
> +        Environment = "PATH=/usr/lib/nordvpn:/run/current-system/sw/bin";

This sounds a bit weird. Is it really needed ?
