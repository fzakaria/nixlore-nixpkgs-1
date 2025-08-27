From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/exim: create spoolDir via systemd-tmpfiles
Date: Wed, 27 Aug 2025 09:39:50 +0000
Message-ID: <385623.rc2303417172@nixpkgs.nixlore.dev>
In-Reply-To: <385623.rc1975376971@nixpkgs.nixlore.dev>
References: <385623@nixpkgs.nixlore.dev> <385623.rc1975376971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385623#discussion_r2303417172
X-GitHub-Login: 4z3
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

Done.
