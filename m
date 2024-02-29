From: "WillPower3309" <WillPower3309@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix: allow lighthouse the CAP_NET_BIND_SERVICE capability if serving dns
Date: Thu, 29 Feb 2024 16:30:53 +0000
Message-ID: <292016.rc1507864182@nixpkgs.nixlore.dev>
In-Reply-To: <292016.rc1507038675@nixpkgs.nixlore.dev>
References: <292016@nixpkgs.nixlore.dev> <292016.rc1507038675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292016#discussion_r1507864182
X-GitHub-Login: WillPower3309
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -88,6 +88,24 @@ in
> [...]
> +              default = false;
> +              description = lib.mdDoc "Whether this node should serve DNS.";
> +            };
> +
> +            dns.host = mkOption {
> +              type = types.str;
> +              default = "[::]";
> +              description = lib.mdDoc "the interface to serve DNS on.";

Nebula does recommend using that value to bind to all interfaces: https://nebula.defined.net/docs/guides/using-lighthouse-dns/#configuration

Will update the description
