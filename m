From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add assertions for migration to `extraConfig`/`configPackages`
Date: Wed, 28 Feb 2024 00:19:13 +0000
Message-ID: <291946.rc1505176994@nixpkgs.nixlore.dev>
In-Reply-To: <291946.patch.5f6dca8403b9@nixpkgs.nixlore.dev>
References: <291946@nixpkgs.nixlore.dev> <291946.patch.5f6dca8403b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291946#discussion_r1505176994
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -293,6 +293,18 @@ in {
> [...]
> +            (
> +              lib.filterAttrs
> +                (name: value:
> +                  lib.hasPrefix "pipewire/" name || name == "pipewire"
> +                )
> +                config.environment.etc
> +            )) == 1;
> +        message = "Using `environment.etc.\"pipewire<...>\"` directly has been deprecated in 24.05. Use `services.pipewire.extraConfig` or `services.piepwire.configPackages` instead.";

Typo alert.
```suggestion
        message = "Using `environment.etc.\"pipewire<...>\"` directly has been deprecated in 24.05. Use `services.pipewire.extraConfig` or `services.pipewire.configPackages` instead.";
```
