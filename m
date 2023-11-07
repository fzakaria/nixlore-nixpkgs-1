From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Tue, 07 Nov 2023 10:30:48 +0000
Message-ID: <265857.rc1384707256@nixpkgs.nixlore.dev>
In-Reply-To: <265857.patch.24e561fabca1@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev> <265857.patch.24e561fabca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#discussion_r1384707256
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
> @@ -130,28 +167,32 @@ let
> [...]
> -      requires = [ "postgresql.service" ];
> -      after = [ "postgresql.service" ];
> -
> -      serviceConfig = {
> -        User = "invidious";
> +    services.nginx.virtualHosts.${cfg.domain} = lib.mkIf cfg.nginx.enable {
> +      locations."~ (^/videoplayback|^/vi/|^/ggpht/|^/sb/)" = {
> +        proxyPass = "http://unix:/run/http3-ytproxy/socket/http-proxy.sock";

Nice that we are using unix sockets 👍🏼
