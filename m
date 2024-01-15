From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oauth2_proxy_nginx: allow placing the login page itself under a separate domain
Date: Mon, 15 Jan 2024 22:08:54 +0000
Message-ID: <273234.rc1452769765@nixpkgs.nixlore.dev>
In-Reply-To: <273234.patch.75c7e616012c@nixpkgs.nixlore.dev>
References: <273234@nixpkgs.nixlore.dev> <273234.patch.75c7e616012c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273234#discussion_r1452769765
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2_proxy_nginx.nix b/nixos/modules/services/security/oauth2_proxy_nginx.nix
> @@ -13,6 +13,19 @@ in
> [...]
> +    domain = mkOption {
> +      type = types.str;
> +      default = lib.head cfg.virtualHosts;
> +      defaultText = literalExpression "lib.head config.services.oauth2_proxy.nginx.virtualHosts";
> +      description = lib.mdDoc ''
> +        The domain under which the oauth2_proxy will be accesible and the path of cookies are set to.
> +        If oauth2-proxy is configured with `cookie.domain` or multiple virtualHosts that are not on the same domain,
> +        this setting must be set to ensure back-redirects are working properly.

```suggestion
        This setting must be set to ensure back-redirects are working properly 
        if oauth2-proxy is configured with `cookie.domain` or multiple `virtualHosts`
        that are not on the same domain.
```

Not sure if better, re-flow the text as you see fit.
