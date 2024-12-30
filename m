From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: update a few defaults
Date: Mon, 30 Dec 2024 17:57:41 +0000
Message-ID: <369242.rc1899706512@nixpkgs.nixlore.dev>
In-Reply-To: <369242.patch.6978b4b5bdea@nixpkgs.nixlore.dev>
References: <369242@nixpkgs.nixlore.dev> <369242.patch.6978b4b5bdea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369242#discussion_r1899706512
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -416,7 +420,8 @@ in {
>      config = {
>        dbtype = mkOption {
>          type = types.enum [ "sqlite" "pgsql" "mysql" ];
> -        default = "sqlite";
> +        default = if versionAtLeast "25.05" config.system.stateVersion then "pgsql" else "sqlite";

Perhaps we should also put out an eval warning that sqlite is being used despite being unfit for production.

Though we can't really recommend existing users to do anything about it given that database migration is *still* broken upstream :/

The intention would be to prevent users like me who have an old stateVersion on their existing machine from unknowingly using sqlite when that's something you really don't want with (currently) not even a way out.

We could perhaps even leave the default value unset, requiring users to explicitly pick their poison.  
Existing users too would need to explicitly choose their current database which would theoretically be a "breaking" change but hardly a bad one and it's arguably better to be a little more explicit here anyways.
