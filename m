From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: report actual vhosts name in assertions/warnings
Date: Sat, 23 Nov 2024 16:37:58 +0000
Message-ID: <345913.rc1855223264@nixpkgs.nixlore.dev>
In-Reply-To: <345913.patch.cdeda25a4310@nixpkgs.nixlore.dev>
References: <345913@nixpkgs.nixlore.dev> <345913.patch.cdeda25a4310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345913#discussion_r1855223264
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -364,4 +383,71 @@ with lib;
> [...]
> +          hasAtLeastHttpListener = listenOptions: any (listenLine: if listenLine ? proxyProtocol then !listenLine.proxyProtocol else true) listenOptions;
> +          hasAtLeastDefaultHttpListener = if cfg.defaultListen != [] then hasAtLeastHttpListener cfg.defaultListen else (cfg.defaultListenAddresses != []);
> +          hasAtLeastVhostHttpListener = if config.listen != [] then hasAtLeastHttpListener config.listen else (config.listenAddresses != []);
> +          vhostAuthority = config.listen != [] || (cfg.defaultListen == [] && config.listenAddresses != []);
> +        in
> +          # Either vhost has precedence and we need a vhost specific http listener
> +          # Either vhost set nothing and inherit from server settings
> +          config.enableACME -> ((vhostAuthority && hasAtLeastVhostHttpListener) || (!vhostAuthority && hasAtLeastDefaultHttpListener));

I always get a headache when staring at this

(no need to change that in this PR, just complaining :p)
