From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grist-core: init at 1.1.13
Date: Sat, 04 May 2024 12:17:58 +0000
Message-ID: <305019.rc1589975986@nixpkgs.nixlore.dev>
In-Reply-To: <305019.patch.f92f2e3aa84b@nixpkgs.nixlore.dev>
References: <305019@nixpkgs.nixlore.dev> <305019.patch.f92f2e3aa84b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305019#discussion_r1589975986
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grist-core.nix b/nixos/modules/services/web-apps/grist-core.nix
> @@ -0,0 +1,136 @@
> [...]
> +        GRIST_DEFAULT_EMAIL = "example@example.com";
> +      };
> +      description = ''
> +        Environment variables used for Grist.
> +        See [](https://github.com/gristlabs/grist-core/tree/v1.1.13?tab=readme-ov-file#environment-variables)
> +        for available environment variables.
> +      '';
> +    };

```suggestion
    };
    environmentFile = mkOption {
      type = with types; nullOr path;
      default = null;
      description = ''
        Environment file for secrets.
        '';
    };

```
