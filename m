From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: update a few defaults
Date: Mon, 30 Dec 2024 15:53:00 +0000
Message-ID: <369242.rc1899637507@nixpkgs.nixlore.dev>
In-Reply-To: <369242.rc1899202669@nixpkgs.nixlore.dev>
References: <369242@nixpkgs.nixlore.dev> <369242.rc1899202669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369242#discussion_r1899637507
X-GitHub-Login: Ma27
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

This would silently activate a postgresql for everyone who has nextcloud already configured, but with a remote database.
So I'd prefer to keep this opt-in.
