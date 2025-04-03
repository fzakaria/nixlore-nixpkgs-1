From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/codeberg-pages: init
Date: Thu, 03 Apr 2025 11:19:59 +0000
Message-ID: <395725.rc2026786332@nixpkgs.nixlore.dev>
In-Reply-To: <395725.patch.1d108073d9d0@nixpkgs.nixlore.dev>
References: <395725@nixpkgs.nixlore.dev> <395725.patch.1d108073d9d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395725#discussion_r2026786332
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/codeberg-pages.nix b/nixos/modules/services/web-apps/codeberg-pages.nix
> @@ -0,0 +1,148 @@
> [...]
> +        '';
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd = {
> +      tmpfiles.rules = [ "d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group} - -" ];

Please use `tmpfiles.settings` instead.

```suggestion
      tmpfiles.settings = {
        "10-codeberge-pages" = {
          ${cfg.statedir} = {
            d = {
              inherit (cfg) group user;
              mode = "0750";
            };
          };
        };
      };
```
