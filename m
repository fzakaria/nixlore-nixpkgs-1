From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: document migration version restrictions
Date: Sun, 11 May 2025 16:18:45 +0000
Message-ID: <406169.rc2083564919@nixpkgs.nixlore.dev>
In-Reply-To: <406169.rc2083561011@nixpkgs.nixlore.dev>
References: <406169@nixpkgs.nixlore.dev> <406169.rc2083561011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406169#discussion_r2083564919
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.md b/nixos/modules/services/misc/forgejo.md
> @@ -24,6 +24,40 @@ Both modules and projects are likely to diverge further with each release.
> [...]
> +NIX_PATH="nixpkgs=https://github.com/NixOS/nixpkgs/archive/3bb45b041e7147e2fd2daf689e26a1f970a55d65.tar.gz" \
> +  nixos-rebuild switch
> +```
> +
> +If using a _flake_ for the NixOS configuration, replace the input:
> +
> +```sh
> +nixos-rebuild switch \

> I personally still feel like having a marked-insecure transition package would be the easiest

Easiest for the user, probably yes, but from a maintainers point of view I get why they don't want to keep an old package possibly indefinitely.

> This would downgrade/upgrade the whole system right

Yes.

> Those would break badly

That's why, with these things, it's always good practice to keep good backups. We could mention it again in the docs, like "Before proceeding, please make a backup of your existing Gitea installation".

> I think the preferred way to do this would be to build only forgejo from that old revision

For a flake, you could add a second nixpkgs input, then specify `services.forgejo.package = inputs.nixpkgs-forgejo-10.legacyPackages.${pkgs.stdenv.hostPlatform.system}.forgejo;`.

For non-flake, you'd need to probably use `npins` or:
```nix
{ pkgs, ... }:
let
  nixpkgs-forgejo-10 = import (pkgs.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "3bb45b041e7147e2fd2daf689e26a1f970a55d65";
    hash = "sha256-8JL5NI9eUcGzzbR/ARkrG81WLwndoxqI650mA/4rUGI=";
  }) {};
in
{
  services.forgejo.package = nixpkgs-forgejo-10.forgejo;
}
```

Should it be documented like that?
