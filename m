From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ooklaserver: init module
Date: Wed, 02 Oct 2024 20:26:44 +0000
Message-ID: <345917.rc1785211084@nixpkgs.nixlore.dev>
In-Reply-To: <345917.patch.91ff788809f2@nixpkgs.nixlore.dev>
References: <345917@nixpkgs.nixlore.dev> <345917.patch.91ff788809f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345917#discussion_r1785211084
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ooklaserver.nix b/nixos/modules/services/misc/ooklaserver.nix
> @@ -0,0 +1,201 @@
> [...]
> +          At least services.ooklaserver.domain has to be specified.
> +        '';
> +      }
> +    ];
> +    security.acme.certs.${cfg.domain} = {
> +      reloadServices = [ "ooklaserver.service" ];
> +      webroot = "/var/lib/acme/acme-challenge";
> +    };

```suggestion
    security.acme.certs = lib.mkIf (cfg.useACMEHost != null) {
      ${cfg.useACMEHost}.reloadServices = [ "ooklaserver.service" ];
    };
```
