From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Mon, 10 Jun 2024 21:16:11 +0000
Message-ID: <279011.rc1633837836@nixpkgs.nixlore.dev>
In-Reply-To: <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1633837836
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -0,0 +1,253 @@
> [...]
> +        };
> +        log_level = cfg.logLevel;
> +        log_path = "/var/log/${cfg.user}";
> +        db =
> +          {
> +            dialect = cfg.dbDialect;
> +          }
> +          // lib.optionalAttrs (cfg.dbDialect == "sqlite") { storage = "/var/lib/${cfg.user}/db.sqlite"; }

```suggestion
          // lib.optionalAttrs (cfg.dbDialect == "sqlite") { storage = "/var/lib/gancio/db.sqlite"; }
```
thats wrong. /var/lib contains the service name, not the user it is running
