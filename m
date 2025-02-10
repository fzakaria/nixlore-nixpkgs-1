From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rss-bridge: refactor, adopt, add package option as well as option to use `caddy` instead of `nginx`
Date: Mon, 10 Feb 2025 22:10:14 +0000
Message-ID: <356516.rc1949970173@nixpkgs.nixlore.dev>
In-Reply-To: <356516.patch.ea5d3f44eee7@nixpkgs.nixlore.dev>
References: <356516@nixpkgs.nixlore.dev> <356516.patch.ea5d3f44eee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356516#discussion_r1949970173
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rss-bridge.nix b/nixos/modules/services/web-apps/rss-bridge.nix
> @@ -98,7 +103,20 @@ in
> [...]
>          default = "rss-bridge";
>          description = ''
> -          Name of the nginx virtualhost to use and setup. If null, do not setup any virtualhost.
> +          Name of the nginx or caddy virtualhost to use and setup. If null, do not setup any virtualhost.
> +        '';
> +      };
> +
> +      virtualHostType = mkOption {

do we want this to be called `webserver`? same as e.g. `services.wordpress.webserver`

not really a blocking point, but consistency might be nice across nixpkgs.
