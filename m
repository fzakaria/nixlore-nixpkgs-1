From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fusion: init at 0.8.9
Date: Mon, 09 Dec 2024 18:38:15 +0000
Message-ID: <353616.rc1876493563@nixpkgs.nixlore.dev>
In-Reply-To: <353616.rc1838536580@nixpkgs.nixlore.dev>
References: <353616@nixpkgs.nixlore.dev> <353616.rc1838536580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353616#discussion_r1876493563
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/fusion.nix b/nixos/modules/services/web-apps/fusion.nix
> @@ -0,0 +1,144 @@
> [...]
> +      description = ''
> +        The paths to the TLS certificate and key files for Fusion.
> +
> +        If these options are set, then Fusion can only be accessed through a secure
> +        TLS connection. If you are using a reverse proxy like Nginx to handle HTTPS,
> +        please leave these unset.
> +      '';
> +    };

[pixelfed](https://github.com/NixOS/nixpkgs/blob/ff5ffbd32324ee8b9f5caeafe904ab17688fcc17/nixos/modules/services/web-apps/pixelfed.nix#L96) uses this well. A minimal example would be

```nix
{
  options.myService = {
    # ...
    domain = lib.mkOption {
      type = lib.types.str;
      description = "FQDN for myService";
      example = "my-service.example.org";
    };

    nginx = lib.mkOption {
      type = lib.types.nullOr (
        lib.types.submodule (import ../web-servers/nginx/vhost-options.nix { inherit config lib; })
      );
      default = { };
      example = lib.literalExpression ''
        {
          enableACME = true;
          forceSSL = true;
        }
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    # ...
    services.nginx = lib.mkIf (cfg.nginx != null) {
      enable = lib.mkDefault true;

      virtualHosts.${cfg.domain} = lib.mkMerge [
        {
          some = "nice";
          defaults = [
            "if"
            "any"
          ];
        }
        cfg.nginx
      ];
    };
  };
}
```
