From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rss-bridge: refactor, adopt, add package option as well as option to use `caddy` instead of `nginx`
Date: Mon, 10 Feb 2025 21:08:52 +0000
Message-ID: <356516.rc1949895287@nixpkgs.nixlore.dev>
In-Reply-To: <356516.patch.ea5d3f44eee7@nixpkgs.nixlore.dev>
References: <356516@nixpkgs.nixlore.dev> <356516.patch.ea5d3f44eee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356516#discussion_r1949895287
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rss-bridge.nix b/nixos/modules/services/web-apps/rss-bridge.nix
> @@ -127,7 +166,7 @@ in
>      services.phpfpm.pools = mkIf (cfg.pool == poolName) {
>        ${poolName} = {
>          user = cfg.user;
> -        settings = mapAttrs (name: mkDefault) {
> +        settings = lib.mapAttrs (name: mkDefault) {
>            "listen.owner" = cfg.user;
>            "listen.group" = cfg.user;

```suggestion
          "listen.group" = cfg.group;
```
