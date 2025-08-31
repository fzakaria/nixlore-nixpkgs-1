From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/paperless: add configureNginx option
Date: Sun, 31 Aug 2025 20:54:42 +0000
Message-ID: <385637.rc2312624276@nixpkgs.nixlore.dev>
In-Reply-To: <385637.patch.4de77741a55e@nixpkgs.nixlore.dev>
References: <385637@nixpkgs.nixlore.dev> <385637.patch.4de77741a55e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385637#discussion_r2312624276
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -380,6 +390,27 @@ in
> [...]
>  
> +        services.nginx = lib.mkIf cfg.configureNginx {
> +          enable = true;
> +          upstreams.paperless.servers."${cfg.address}:${toString cfg.port}" = { };
> +          virtualHosts.${cfg.domain} = {
> +            forceSSL = lib.mkDefault true;
> +            locations = {
> +              "/".proxyPass = "http://paperless";

I guess we need `priority` here to ensure the correct order of `locations` in the final `/etc/nginx/nginx.conf`?
