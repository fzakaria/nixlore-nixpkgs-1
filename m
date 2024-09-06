From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Fri, 06 Sep 2024 16:06:09 +0000
Message-ID: <279011.rc1747375017@nixpkgs.nixlore.dev>
In-Reply-To: <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1747375017
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -0,0 +1,280 @@
> [...]
> +              example = "::";
> +              description = ''
> +                The address (IPv4, IPv6 or DNS) for the gancio server to listen on.
> +              '';
> +            };
> +            port = mkOption {
> +              type = types.port;
> +              default = 13120;

Ports shouldn't be hardcoded, there are way too little possible values to avoid conflicts.

There seems to be the option to run nuxt with a unix domain socket, that might be the better option. Or we force the user to set this.
