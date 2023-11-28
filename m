From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/maubot: init
Date: Tue, 28 Nov 2023 10:45:56 +0000
Message-ID: <265368.rc1407566798@nixpkgs.nixlore.dev>
In-Reply-To: <265368.patch.00070cf866af@nixpkgs.nixlore.dev>
References: <265368@nixpkgs.nixlore.dev> <265368.patch.00070cf866af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265368#discussion_r1407566798
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/maubot.nix b/nixos/modules/services/matrix/maubot.nix
> @@ -0,0 +1,445 @@
> [...]
> +                  description = mdDoc ''
> +                    The port to listen on
> +                  '';
> +                };
> +                public_url = mkOption {
> +                  type = types.str;
> +                  default = "http://localhost:${toString cfg.settings.server.port}";
> +                  defaultText = literalExpression ''"http://localhost:''${toString config.services.maubot.settings.server.port}"'';

```suggestion
                  default = "http://${cfg.settings.server.hostname}:${toString cfg.settings.server.port}";
                  defaultText = literalExpression ''"http://${config.services.maubot.settings.server.hostname}:''${toString config.services.maubot.settings.server.port}"'';
```

If we already have the hostname, why not use it here as well by default?
