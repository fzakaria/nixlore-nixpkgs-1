From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mealie: allow writing to the data directory
Date: Tue, 07 May 2024 23:16:38 +0000
Message-ID: <309969.rc1593200992@nixpkgs.nixlore.dev>
In-Reply-To: <309969.patch.c5a54c2d6b19@nixpkgs.nixlore.dev>
References: <309969@nixpkgs.nixlore.dev> <309969.patch.c5a54c2d6b19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309969#discussion_r1593200992
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -50,7 +50,7 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> -    systemd.services.mealie = {
> +    systemd.services.mealie = rec {

note: `rec` is required in order to allow referencing the `environment` key from within the same set.
