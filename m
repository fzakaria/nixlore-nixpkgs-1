From: "zyhe16" <zyhe16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Flatpak: NixOS-integrated Flatpak package management
Date: Thu, 10 Oct 2024 18:50:30 +0000
Message-ID: <347605.rc1795939343@nixpkgs.nixlore.dev>
In-Reply-To: <347605.rc1795540862@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev> <347605.rc1795540862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605#discussion_r1795939343
X-GitHub-Login: zyhe16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
> @@ -1,7 +1,47 @@
>  # flatpak service.
>  { config, lib, pkgs, ... }:
> +
>  let
>    cfg = config.services.flatpak;
> +
> +  flatpakCommand = "${cfg.package}/bin/flatpak";

Although it's working but changing to `lib.getExe cfg.package` gives evaluation error
```
trace: evaluation warning: getExe: Package "flatpak-1.14.10" does not have the meta.mainProgram attribute.
```
