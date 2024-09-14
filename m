From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modules/noneGraphicalOverlay: rename from noXlibs to reduce confusion
Date: Sat, 14 Sep 2024 22:54:27 +0000
Message-ID: <341909.rc1759884643@nixpkgs.nixlore.dev>
In-Reply-To: <341909.patch.edfc00ae07d8@nixpkgs.nixlore.dev>
References: <341909@nixpkgs.nixlore.dev> <341909.patch.edfc00ae07d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341909#discussion_r1759884643
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/none-graphic-overlay.nix b/nixos/modules/config/none-graphic-overlay.nix
> @@ -1,22 +1,39 @@
> [...]
> +        :::
>        '';
>      };
>    };
>  
> -  config = lib.mkIf config.environment.noXlibs {
> +  imports = [
> +    (lib.mkRemovedOptionModule [ "environment" "noXlibs" ] "The environment.noXlibs option got renamed to environment.noneGraphicOverlay. Please make sure to properly read the description of the option if you want to continue to use it.")

nit, the option name is already mentioned by `mkRemovedOptionModule`
```suggestion
    (lib.mkRemovedOptionModule [ "environment" "noXlibs" ] "This option got renamed to environment.noneGraphicOverlay. Please make sure to properly read the description of the option if you want to continue to use it.")
```
