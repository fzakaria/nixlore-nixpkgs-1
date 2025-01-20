From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Mon, 20 Jan 2025 18:33:05 +0000
Message-ID: <373201.rc1922753804@nixpkgs.nixlore.dev>
In-Reply-To: <373201.rc1922726784@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.rc1922726784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1922753804
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -218,6 +218,34 @@ runCmd() {
> [...]
> +    # Try config.nixpkgs.source from NixOS config
> +    if nixpkgsPath=$(test -n "$NIXOS_CONFIG" && runCmd nix-instantiate --eval --expr "
> +     (import <nixpkgs/nixos> {
> +       configuration = {
> +         imports = [ $NIXOS_CONFIG ];
> +         _module.check = false;
> +       };
> +     }).config.nixpkgs.source

Nah it's totally possible. With https://github.com/NixOS/nixpkgs/pull/333788, you can write a `/etc/nixos/system.nix` as follows:

```nix
let
  nixpkgs = fetchTarball { ... };
in
import (nixpkgs + "/nixos") {
  configuration = {
    environment.systemPackages = [ ... ];
  };
  # Or if you want to have the traditional `configuration.nix`:
  # configuration = ./configuration.nix;
}
```

And `nixos-rebuild switch` works.
