From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: allow lighthouse the CAP_NET_BIND_SERVICE capability if serving dns
Date: Thu, 29 Feb 2024 05:37:31 +0000
Message-ID: <292016.rc1507038794@nixpkgs.nixlore.dev>
In-Reply-To: <292016.patch.b000c7ad80d1@nixpkgs.nixlore.dev>
References: <292016@nixpkgs.nixlore.dev> <292016.patch.b000c7ad80d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292016#discussion_r1507038794
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -88,6 +88,24 @@ in
> [...]
> +              type = types.str;
> +              default = "[::]";
> +              description = lib.mdDoc "the interface to serve DNS on.";
> +            };
> +
> +            dns.port = mkOption {
> +              type = types.port;
> +              default = 53;

Probably pick 5353 in case they have another DNS server.
