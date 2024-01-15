From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oauth2_proxy_nginx: allow placing the login page itself under a separate domain
Date: Mon, 15 Jan 2024 22:01:30 +0000
Message-ID: <273234.rc1452766875@nixpkgs.nixlore.dev>
In-Reply-To: <273234.patch.75c7e616012c@nixpkgs.nixlore.dev>
References: <273234@nixpkgs.nixlore.dev> <273234.patch.75c7e616012c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273234#discussion_r1452766875
X-GitHub-Login: pbsds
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

This will cause an eval error (via the `lib.head` default) if both nginx and oauth2_proxy are enabled, and the oauth2_proxy.nginx backend is unused. What if the user wants to configure oauth2_proxy in caddy while reverse proxying to nginx due to some php service with a bunch of route rules.
