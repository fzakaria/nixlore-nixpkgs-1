From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mobilizon: update nginx config, mobilizon: fix media proxy
Date: Sat, 08 Feb 2025 20:47:18 +0000
Message-ID: <374273.rc1947945740@nixpkgs.nixlore.dev>
In-Reply-To: <374273.patch.92dfde3dd8ab@nixpkgs.nixlore.dev>
References: <374273@nixpkgs.nixlore.dev> <374273.patch.92dfde3dd8ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374273#discussion_r1947945740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mobilizon.nix b/nixos/modules/services/web-apps/mobilizon.nix
> @@ -424,34 +432,35 @@ in
> [...]
> -            proxy_set_header X-Real-IP $remote_addr;
> -            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
> -            proxy_set_header X-Forwarded-Proto $scheme;
> -          '';
>            locations."/" = {
>              inherit proxyPass;
> +            proxyWebsockets = true;
> +            recommendedProxySettings = true;

```suggestion
            recommendedProxySettings = lib.mkDefault true;
```
In my deployment I need to turn this off because otherwise proxy protocol doesn't work as expected.
