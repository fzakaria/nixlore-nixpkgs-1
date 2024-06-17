From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/flood: init
Date: Mon, 17 Jun 2024 23:23:46 +0000
Message-ID: <317530.rc1643540154@nixpkgs.nixlore.dev>
In-Reply-To: <317530.rc1643509368@nixpkgs.nixlore.dev>
References: <317530@nixpkgs.nixlore.dev> <317530.rc1643509368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317530#discussion_r1643540154
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/flood.nix b/nixos/modules/services/torrent/flood.nix
> @@ -0,0 +1,86 @@
> [...]
> +        ProtectSystem = "strict";
> +        RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
> +        RestrictNamespaces = true;
> +        RestrictRealtime = true;
> +        RestrictSUIDSGID = true;
> +        StateDirectory = "flood";
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [ "~@privileged" ];

I am almost sure that I did this on purpose, because I was playing with hardening for this service and what I got above was pretty much the most I could harden without breaking it.

But let me try again.
