From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/invidious: cleanup, allow for easy scaling and load balancing, add http3-ytproxy
Date: Tue, 07 Nov 2023 10:30:28 +0000
Message-ID: <265857.rc1384706887@nixpkgs.nixlore.dev>
In-Reply-To: <265857.patch.24e561fabca1@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev> <265857.patch.24e561fabca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857#discussion_r1384706887
X-GitHub-Login: SuperSandro2000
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

I don't think you can proxy to 0.0.0.0, unless this is something special in nginx but with normal routing in mind this should fail. Did you explicitly test this?
