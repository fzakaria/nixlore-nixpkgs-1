From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oauth2_proxy_nginx: allow placing the login page itself under a separate domain
Date: Sat, 02 Mar 2024 22:05:13 +0000
Message-ID: <273234.rc1510083623@nixpkgs.nixlore.dev>
In-Reply-To: <273234.rc1452766875@nixpkgs.nixlore.dev>
References: <273234@nixpkgs.nixlore.dev> <273234.rc1452766875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273234#discussion_r1510083623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2_proxy_nginx.nix b/nixos/modules/services/security/oauth2_proxy_nginx.nix
> @@ -21,22 +34,26 @@ in
> [...]
> -    recommendedProxySettings = true; # needed because duplicate headers
> -  }) ++ (map (vhost: {
> -    virtualHosts.${vhost} = {
> -      locations."/oauth2/" = {
> +
> +  config.services.nginx = mkIf config.services.oauth2_proxy.enable (mkMerge ([
> +    {
> +      virtualHosts.${cfg.domain}.locations."/oauth2/" = {

I've removed the default
