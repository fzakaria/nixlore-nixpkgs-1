From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bookstack: 24.12.1 -> 25.05.1, nixos/bookstack: refactor, nixosTests.bookstack: init
Date: Sun, 23 Mar 2025 04:02:13 +0000
Message-ID: <389071.rc2009005561@nixpkgs.nixlore.dev>
In-Reply-To: <389071.rc2001537746@nixpkgs.nixlore.dev>
References: <389071@nixpkgs.nixlore.dev> <389071.rc2001537746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389071#discussion_r2009005561
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
> @@ -215,238 +366,120 @@ in {
> [...]
> -            fastcgi_pass unix:${config.services.phpfpm.pools."bookstack".socket};
> -          '';
> -          "~ \\.(js|css|gif|png|ico|jpg|jpeg)$" = {
> -            extraConfig = "expires 365d;";
> +      virtualHosts.${cfg.hostname} = lib.mkMerge [
> +        cfg.nginx
> +        {
> +          root = lib.mkForce "${cfg.package}/public";

Not in this module. It is defined in the [vhost-options](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-servers/nginx/vhost-options.nix) submodule.
