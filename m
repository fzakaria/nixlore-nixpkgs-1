From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Wed, 08 Jan 2025 22:09:52 +0000
Message-ID: <372170.rc1907920620@nixpkgs.nixlore.dev>
In-Reply-To: <372170.rc1907813273@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.rc1907813273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1907920620
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
> @@ -0,0 +1,69 @@
> [...]
> +          ];
> +        }
> +      );
> +    };
> +  };
> +  config = {
> +    # Note that this is the systemd.services option above, not the system one.
> +    systemd.services."" = {

They're prefixed by the service attribute path, or you could say `""` is the suffix.

`system.services."foo".systemd.service."bar"` => `systemd.services.foo-bar`
`system.services."foo".systemd.service.""` => `systemd.services.foo`
`system.services."foo".services."db".systemd.service."autovacuum"` => `systemd.services.foo-db-autovacuum`
