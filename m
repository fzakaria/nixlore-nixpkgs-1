From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Sat, 17 May 2025 15:50:18 +0000
Message-ID: <406725.rc2094153232@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2093982517@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2093982517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2094153232
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,98 @@
> [...]
> +    };
> +
> +    systemd.user.services.norduserd = {
> +      description = "NordUserD Service";
> +      after = [ "network.target" ];
> +      wantedBy = [ "default.target" ];
> +      serviceConfig = {
> +        ExecStart = "${nordvpnPkg}/bin/norduserd";

Just like you did in `systemd.services.nordvpnd`
