From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crabfit: init at unstable-2023-08-02
Date: Thu, 04 Apr 2024 18:35:55 +0000
Message-ID: <300917.rc1552234875@nixpkgs.nixlore.dev>
In-Reply-To: <300917.rc1552068686@nixpkgs.nixlore.dev>
References: <300917@nixpkgs.nixlore.dev> <300917.rc1552068686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300917#discussion_r1552234875
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/crabfit.nix b/nixos/modules/services/web-apps/crabfit.nix
> @@ -0,0 +1,171 @@
> [...]
> +            frontend_url = cfg.frontend.host;
> +          };
> +        '';
> +
> +        description = ''
> +          The patched frontend, using the correct urls for the API and frontend.
> +        '';
> +      };

something like:
```nix
config.services.crabfit.frontend.package = (pkgs.crabfit-frontend.override {
          api_url = "https://${cfg.api.host}";
          frontend_url = cfg.frontend.host;
        });
```

but I'm fine with leaving it as is until https://github.com/NixOS/nixpkgs/pull/300917#discussion_r1552093453 is resolved.
