From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prowlarr: use DynamicUser again, configure bind mount
Date: Sun, 25 May 2025 13:54:23 +0000
Message-ID: <410531.rc2106209613@nixpkgs.nixlore.dev>
In-Reply-To: <410531.rc2106203996@nixpkgs.nixlore.dev>
References: <410531@nixpkgs.nixlore.dev> <410531.rc2106203996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410531#discussion_r2106209613
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/servarr/prowlarr.nix b/nixos/modules/services/misc/servarr/prowlarr.nix
> @@ -55,38 +45,38 @@ in
> [...]
>            EnvironmentFile = cfg.environmentFiles;
> -          ExecStart = "${lib.getExe cfg.package} -nobrowser -data='${cfg.dataDir}'";
> +          ExecStart = "${lib.getExe cfg.package} -nobrowser -data=/var/lib/prowlarr";
>            Restart = "on-failure";
>          };
> +        unitConfig = {
> +          RequiresMountsFor = "/var/lib/private/prowlarr";
> +        };

Oh, TIL thanks!
