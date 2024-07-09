From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/limesurvey: switch to nginx
Date: Tue, 09 Jul 2024 13:39:19 +0000
Message-ID: <325665.rc1670551541@nixpkgs.nixlore.dev>
In-Reply-To: <325665.patch.d4cb3a6b5e42@nixpkgs.nixlore.dev>
References: <325665@nixpkgs.nixlore.dev> <325665.patch.d4cb3a6b5e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325665#discussion_r1670551541
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
> @@ -154,18 +154,21 @@ in
> [...]
>  
>      virtualHost = mkOption {
> -      type = types.submodule (import ../web-servers/apache-httpd/vhost-options.nix);
> +      type = types.submodule (
> +        recursiveUpdate
> +          (import ../web-servers/nginx/vhost-options.nix { inherit config lib; })
> +          { }
> +      );

`cfg.virtualHost` is not merged with `services.nginx.virtualHosts.${cfg.virtualHost.serverName}` as far as I can see.
