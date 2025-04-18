From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add plainRedirectExtraConfig
Date: Fri, 18 Apr 2025 22:11:20 +0000
Message-ID: <340170.rc2051175192@nixpkgs.nixlore.dev>
In-Reply-To: <340170.patch.7e58bfdf3819@nixpkgs.nixlore.dev>
References: <340170@nixpkgs.nixlore.dev> <340170.patch.7e58bfdf3819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340170#discussion_r2051175192
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
> @@ -320,6 +320,15 @@ with lib;
>        '';
>      };
>  
> +    extraConfigForceSSL = mkOption {
> +      type = types.lines;
> +      default = "";

This is kind of a misuse of the `example` attribute since the example should be copy-paste-able as a value, but i'd love to show users some example that is both self-contained in context and that serves as a motivation/reason as to why this option is interesting/useful.  

```suggestion
      default = "";
      example = literalExpression ''
        forceSSL = true;
        extraConfig = '''
          error_log /var/log/nginx/example.com_error.log;
          access_log /var/log/nginx/example.com_access.log;
        ''';
        extraConfigForceSSL = '''
          error_log /var/log/nginx/example.com_error.log;
          access_log /var/log/nginx/example.com_access.log;
        ''';
      '';
```

Can you perhaps think of any more succinct example?
