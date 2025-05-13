From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Tue, 13 May 2025 10:33:45 +0000
Message-ID: <406725.rc2086491447@nixpkgs.nixlore.dev>
In-Reply-To: <406725.patch.f65e0d1c5f59@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.patch.f65e0d1c5f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2086491447
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,83 @@
> [...]
> +            Environment = "PATH=/run/current-system/sw/bin";
> +            ExecStart = "${nordvpnPkg}/sbin/nordvpnd";
> +            ExecStartPre = ''
> +              ${pkgs.bash}/bin/bash -c '\
> +                if [ -z "$(ls -A /var/lib/nordvpn)" ]; then \
> +                  cp -r ${nordvpnPkg}/var/lib/nordvpn/* /var/lib/nordvpn; \
> +                fi'
> +            '';

I don't think this is required.
