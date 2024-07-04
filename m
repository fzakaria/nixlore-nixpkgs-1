From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Thu, 04 Jul 2024 07:24:44 +0000
Message-ID: <318727.rc1665254680@nixpkgs.nixlore.dev>
In-Reply-To: <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1665254680
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -162,32 +245,38 @@ in
> [...]
>        in
>        {
>          seaf-server = {
>            description = "Seafile server";
>            partOf = [ "seafile.target" ];
> -          after = [ "network.target" ];
> +          unitConfig.RequiresMountsFor = optionalDataDir;
> +          requires = [ "mysql.service" ];

you could use a new option as mentioned above here to only conditionally require this if it's running locally
