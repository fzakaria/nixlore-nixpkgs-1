From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Wed, 14 May 2025 07:55:22 +0000
Message-ID: <406725.rc2088312667@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2088288274@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2088288274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2088312667
X-GitHub-Login: different-error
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

`nordvpnd` calls the `wg` and `openvpn` binaries, located in `/usr/lib/nordvpn`. It also requires several other binaries available in the current system. If preferred, I can add them individually to the `systemd.services.nordvpnd.path` instead (and in the process get rid of relying on the binaries found in `/usr/lib/nordvpn` and `/run/current-system/sw/bin`)?
