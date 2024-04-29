From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plex: Harden plex service
Date: Mon, 29 Apr 2024 04:36:34 +0000
Message-ID: <293118.rc1582530971@nixpkgs.nixlore.dev>
In-Reply-To: <293118.rc1582423558@nixpkgs.nixlore.dev>
References: <293118@nixpkgs.nixlore.dev> <293118.rc1582423558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293118#discussion_r1582530971
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/plex.nix b/nixos/modules/services/misc/plex.nix
> @@ -133,6 +133,23 @@ in
> [...]
> +        PrivateTmp = true;
> +        PrivateDevices = true;
> +        ProtectSystem = true;
> +        ProtectHome = true;
> +        ProtectControlGroups = true;
> +        ProtectKernelModules = true;
> +        ProtectKernelTunables = true;
> +        RestrictAddressFamilies = ["AF_UNIX" "AF_INET" "AF_INET5" "AF_NETLINK"];

Oops, I'll fix that
