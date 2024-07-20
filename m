From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Sat, 20 Jul 2024 09:58:17 +0000
Message-ID: <318727.rc1685354139@nixpkgs.nixlore.dev>
In-Reply-To: <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.patch.073099d0f7a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1685354139
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/seafile.nix b/nixos/modules/services/networking/seafile.nix
> @@ -138,22 +245,52 @@ in
>    ###### Implementation
>  
>    config = mkIf cfg.enable {
> +    services.mysql = {
> +      enable = true;

Users might want to use their existing remote instance, we should flag local creation behind a configuration option (something like [database.createLocally](https://search.nixos.org/options?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=database.createLocally))
