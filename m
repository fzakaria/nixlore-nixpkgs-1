From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bookstack: 24.12.1 -> 25.05.1, nixos/bookstack: refactor, nixosTests.bookstack: init
Date: Thu, 20 Mar 2025 13:19:54 +0000
Message-ID: <389071.rc2005628578@nixpkgs.nixlore.dev>
In-Reply-To: <389071.rc2001537746@nixpkgs.nixlore.dev>
References: <389071@nixpkgs.nixlore.dev> <389071.rc2001537746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389071#discussion_r2005628578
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

It's required for this to work, else there is an error about `root` being defined twice.
