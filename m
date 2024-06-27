From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fedimintd: init services
Date: Thu, 27 Jun 2024 11:13:48 +0000
Message-ID: <322815.rc1656950279@nixpkgs.nixlore.dev>
In-Reply-To: <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
References: <322815@nixpkgs.nixlore.dev> <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322815#discussion_r1656950279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
> @@ -0,0 +1,357 @@
> [...]
> +            '';
> +          }
> +          {
> +            assertion = cfg.api.address != null;
> +            message = ''
> +              `services.fedimintd.${fedimintdName}.api.address` must be set to address reachable by the clients, with TLS terminated by external service (typically nginx), and relayed to the fedimintd bind address.
> +
> +              Example: `wss://api.mymint.org`.

Same here, We should probably use URI
