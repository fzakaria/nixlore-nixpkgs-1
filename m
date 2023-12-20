From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oauth2_proxy_nginx: allow placing the login page itself under a separate domain
Date: Wed, 20 Dec 2023 01:25:48 +0000
Message-ID: <273234.rc1432087944@nixpkgs.nixlore.dev>
In-Reply-To: <273234.rc1431940026@nixpkgs.nixlore.dev>
References: <273234@nixpkgs.nixlore.dev> <273234.rc1431940026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273234#discussion_r1432087944
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2_proxy_nginx.nix b/nixos/modules/services/security/oauth2_proxy_nginx.nix
> @@ -13,6 +13,18 @@ in
> [...]
> +    domain = mkOption {
> +      type = types.str;
> +      default = lib.head cfg.virtualHosts;
> +      defaultText = literalExpression "lib.head config.services.oauth2_proxy.nginx.virtualHosts";
> +      description = lib.mdDoc ''
> +        The domain under which the oauth2_proxy will be accesible and cookies are set.
> +        If cookie.domain is set or multiple virtualHosts are configured, likely this setting should be set, too.
> +        Likely whitelist-domain should be configured to allow the redirects back.

I gave it a shot but writting is not a strong skill that I have.
