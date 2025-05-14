From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Wed, 14 May 2025 08:09:05 +0000
Message-ID: <406725.rc2088337511@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2088288895@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2088288895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2088337511
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
> @@ -0,0 +1,66 @@
> [...]
> +    systemd.tmpfiles.rules = [
> +      # nordvpnd relies on hardcorded path to the following
> +      "L /usr/lib/nordvpn - - - - ${nordvpnPkg}/lib/nordvpn"
> +      # this fold will contain the socket used between nordvpnd and nordvpn
> +      "D /run/nordvpn 0770 root nordvpn"
> +    ];
> +
> +    users.groups.nordvpn = { };

Have you tried removing that and using systemd's `DynamicUser` directive? Have a look at other NixOS services for some inspiration.
