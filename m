From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mealie: allow writing to the data directory
Date: Fri, 14 Jun 2024 09:38:17 +0000
Message-ID: <309969.rc1639560760@nixpkgs.nixlore.dev>
In-Reply-To: <309969.rc1593200992@nixpkgs.nixlore.dev>
References: <309969@nixpkgs.nixlore.dev> <309969.rc1593200992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309969#discussion_r1639560760
X-GitHub-Login: ambroisie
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

Using `config` as a module argument and referencing `config.path.to.the.option` should be preferred -- it deals better with the module system's merging behaviour.
