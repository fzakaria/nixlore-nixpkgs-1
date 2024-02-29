From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: allow lighthouse the CAP_NET_BIND_SERVICE capability if serving dns
Date: Thu, 29 Feb 2024 05:39:46 +0000
Message-ID: <292016.rc1507040049@nixpkgs.nixlore.dev>
In-Reply-To: <292016.patch.b000c7ad80d1@nixpkgs.nixlore.dev>
References: <292016@nixpkgs.nixlore.dev> <292016.patch.b000c7ad80d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292016#discussion_r1507040049
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -200,8 +229,8 @@ in
>                Restart = "always";
>                ExecStart = "${netCfg.package}/bin/nebula -config ${configFile}";
>                UMask = "0027";
> -              CapabilityBoundingSet = "CAP_NET_ADMIN";
> -              AmbientCapabilities = "CAP_NET_ADMIN";
> +              CapabilityBoundingSet = if settings.lighthouse.serve_dns then "CAP_NET_ADMIN CAP_NET_BIND_SERVICE" else "CAP_NET_ADMIN";
> +              AmbientCapabilities = if settings.lighthouse.serve_dns then "CAP_NET_ADMIN CAP_NET_BIND_SERVICE" else "CAP_NET_ADMIN";

Factor these out into a function. Also, something like this would be useful:

`if (settings.lighthouse.serve_dns && settings.lighthouse.dns.port <= 1024) ...`

So that way we don't give CAP_NET_BIND_SERVICE if it's not necessary.
