From: "michaelfranzl" <michaelfranzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/exim: create spoolDir via systemd-tmpfiles
Date: Tue, 26 Aug 2025 14:20:55 +0000
Message-ID: <385623.rc2301165597@nixpkgs.nixlore.dev>
In-Reply-To: <385623.rc1975376971@nixpkgs.nixlore.dev>
References: <385623@nixpkgs.nixlore.dev> <385623.rc1975376971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385623#discussion_r2301165597
X-GitHub-Login: michaelfranzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/exim.nix b/nixos/modules/services/mail/exim.nix
> @@ -121,20 +121,19 @@ in
> [...]
> -          ${coreutils}/bin/chown ${cfg.user}:${cfg.group} ${cfg.spoolDir}
> -        fi
> -      '';
>      };
>  
> +    systemd.tmpfiles.rules = [
> +      "d ${cfg.spoolDir} 700 ${cfg.user} ${cfg.group}"
> +    ];

I tested the following:

```nix
    systemd.tmpfiles.settings = {
      "exim" = {
        "${cfg.spoolDir}" = {
          d = {
            mode = "0700";
            user = cfg.user;
            group = cfg.group;
          };
        };
      };
    };
```

`/var/spool/exim` was created with the declared permissions.
