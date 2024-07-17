From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] odoo fixes
Date: Wed, 17 Jul 2024 21:49:52 +0000
Message-ID: <327729.rc1681807943@nixpkgs.nixlore.dev>
In-Reply-To: <327729.rc1680615902@nixpkgs.nixlore.dev>
References: <327729@nixpkgs.nixlore.dev> <327729.rc1680615902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327729#discussion_r1681807943
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/finance/odoo.nix b/nixos/modules/services/finance/odoo.nix
> @@ -113,7 +115,9 @@ in
>            "HOME=%S/odoo"
>            "ODOO_RC=${cfgFile}"
>          ];
> -      };
> +      } // (lib.optionalAttrs cfg.autoInit {
> +        ExecStartPre = "${cfg.package}/bin/odoo --init=INIT --database=odoo --db_user=odoo --stop-after-init";

I assume, if plugins are changed init does not need to be re-run? Then :+1:
