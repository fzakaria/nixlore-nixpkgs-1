From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fedimintd: init services
Date: Thu, 27 Jun 2024 11:12:52 +0000
Message-ID: <322815.rc1656949197@nixpkgs.nixlore.dev>
In-Reply-To: <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
References: <322815@nixpkgs.nixlore.dev> <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322815#discussion_r1656949197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
> @@ -0,0 +1,357 @@
> [...]
> +            if cfg.api.openFirewall then [
> +              cfg.api.port
> +            ] else [ ]
> +          ) ++ (
> +            if cfg.p2p.openFirewall then [
> +              cfg.p2p.port
> +            ] else [ ]
> +          )

```suggestion
          (
            lib.optional cfg.api.openFirewall cfg.api.port
            ++ lib.optional cfg.p2p.openFirewall cfg.p2p.port
          )
```
