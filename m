From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Tue, 23 Jul 2024 08:30:55 +0000
Message-ID: <310474.rc1687653280@nixpkgs.nixlore.dev>
In-Reply-To: <310474.patch.1c77c14c21d4@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev> <310474.patch.1c77c14c21d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#discussion_r1687653280
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/todesk.nix b/nixos/modules/services/monitoring/todesk.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +    systemd.services.todeskd = {
> +      description = "ToDesk Daemon Service";
> +
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" "nss-lookup.target" ];
> +      after = [ "network-online.target" ];
> +      before = [ "nss-lookup.target" ];

why does this service need to start before "A target that should be used as synchronization point for all host/network name service lookups" (https://www.freedesktop.org/software/systemd/man/latest/systemd.special.html)
