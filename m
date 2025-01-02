From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/homer: init
Date: Thu, 02 Jan 2025 15:43:21 +0000
Message-ID: <368594.rc1901004885@nixpkgs.nixlore.dev>
In-Reply-To: <368594.patch.4cff6cd191f1@nixpkgs.nixlore.dev>
References: <368594@nixpkgs.nixlore.dev> <368594.patch.4cff6cd191f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368594#discussion_r1901004885
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homer.nix b/nixos/modules/services/web-apps/homer.nix
> @@ -0,0 +1,197 @@
> [...]
> +        then homerPackageWithConfig
> +        else cfg.package;
> +      '';
> +      type = lib.types.package;
> +      description = ''
> +        Final derivation containing the fully built static files
> +      '';
> +    };

Instead of building a complete separate package with the config in it - how about just serving the file directly at the correct endpoint?

E.g. for nginx I'm currently using something like this:
```nix
      locations."= /assets/config.yml" = {
        root = "${dirOf configFile}";
        tryFiles = "/${baseNameOf configFile} =404";
        extraConfig = ''
          expires -1;
        '';
      };
``` 

where `configFile` is just
```nix
  configFile =
    pkgs.writeText "homer-config.yml" (generators.toYAML { } cfg.settings);
```
