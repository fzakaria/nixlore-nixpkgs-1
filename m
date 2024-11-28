From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: init at 1.2.42
Date: Thu, 28 Nov 2024 18:30:33 +0000
Message-ID: <357229.rc1862583507@nixpkgs.nixlore.dev>
In-Reply-To: <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
References: <357229@nixpkgs.nixlore.dev> <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357229#discussion_r1862583507
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kanboard.nix b/nixos/modules/services/web-apps/kanboard.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +    # Nginx
> +    virtualHost = mkOption {
> +      type = lib.types.str;
> +      description = ''
> +        FQDN for the kanboard instance.
> +      '';
> +    };

```suggestion
    domain = lib.mkOption {
      type = lib.types.str;
      description = "FQDN for the Kanboard instance.";
      example = "kanboard.example.org";
    };

    nginx = mkOption {
      type = types.nullOr (types.submodule
        (import ../web-servers/nginx/vhost-options.nix {
          inherit config lib;
        }));
      default = null;
      description = ''
        With this option, you can customize an NGINX virtual host which already has sensible defaults for Kanboard.
        Set to `{ }` if you do not need any customization for the virtual host.
        If enabled, then by default, the {option}`serverName` is
        `''${domain}`,
        If this is set to null (the default), no NGINX virtual host will be configured.
      '';
      example = literalExpression ''
        {
          enableACME = true;
          forceHttps = true;
        }
      '';
    };
```

We can re-use some of the NGINX module's options here
