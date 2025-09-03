From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karakeep: changing cache dir location away from nix store
Date: Wed, 03 Sep 2025 11:16:22 +0000
Message-ID: <416531.rc2318644394@nixpkgs.nixlore.dev>
In-Reply-To: <416531.rc2317539593@nixpkgs.nixlore.dev>
References: <416531@nixpkgs.nixlore.dev> <416531.rc2317539593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416531#discussion_r2318644394
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/karakeep.nix b/nixos/modules/services/web-apps/karakeep.nix
> @@ -169,7 +169,11 @@ in
>          "karakeep-workers.service"
>        ];
>        partOf = [ "karakeep.service" ];
> -      environment = karakeepEnv;
> +      environment = {
> +        # uses systemd unit CacheDirectory instead of in nix store
> +        NEXT_CACHE_DIR = "$CACHE_DIRECTORY";

Thanks, I thought this worked but I must have tested it wrong.

TIL about using man to read the systemd documentation (instead of the website)! Thanks!
