From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Tue, 07 Nov 2023 15:26:09 +0000
Message-ID: <265857.rc1385103446@nixpkgs.nixlore.dev>
In-Reply-To: <265857.rc1384706887@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev> <265857.rc1384706887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#discussion_r1385103446
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
> @@ -162,14 +203,28 @@ let
> [...]
> +    in
> +    {
>        enable = true;
>        virtualHosts.${cfg.domain} = {
> -        locations."/".proxyPass = "http://127.0.0.1:${toString cfg.port}";
> +        locations."/".proxyPass =
> +          if cfg.serviceScale == 1 then
> +            "http://${ip}:${toString cfg.port}"

That's what the `if` a few lines above is for. If Invidious is configured to listen on 0.0.0.0, nginx will proxy to 127.0.0.1, otherwise nginx will proxy to whatever address Invidious is listening to.
