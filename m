From: "mrjones2014" <mrjones2014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ente: init modules
Date: Mon, 08 Sep 2025 16:50:26 +0000
Message-ID: <406847.rc2330809565@nixpkgs.nixlore.dev>
In-Reply-To: <406847.rc2330387406@nixpkgs.nixlore.dev>
References: <406847@nixpkgs.nixlore.dev> <406847.rc2330387406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406847#discussion_r2330809565
X-GitHub-Login: mrjones2014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/ente.md b/nixos/modules/services/web-apps/ente.md
> @@ -0,0 +1,181 @@
> [...]
> +  services.nginx = {
> +    recommendedProxySettings = true; # This is important!
> +    virtualHosts."accounts.${domain}".enableACME = true;
> +    virtualHosts."albums.${domain}".enableACME = true;
> +    virtualHosts."api.${domain}".enableACME = true;
> +    virtualHosts."cast.${domain}".enableACME = true;
> +    virtualHosts."photos.${domain}".enableACME = true;
> +  };

If you need a data point, I have a custom NixOS module in my config so I always do `configureNginx = false;` for services, and my custom module allows me to just do `services.nginx.subdomains.mysubdomain.port = 9876;` (with some other options available too but you get the idea).

All my services use `useACMEHost`, not `enableACME`.

My personal opinion is to just leave NGINX up to the user to configure, because usually I want something slightly different from what's available via the service's own options.
