From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 17:45:19 +0000
Message-ID: <286522.rc1478640799@nixpkgs.nixlore.dev>
In-Reply-To: <286522.patch.3f650b567f57@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.patch.3f650b567f57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478640799
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/plasma6.nix b/nixos/modules/services/x11/desktop-managers/plasma6.nix
> @@ -0,0 +1,263 @@
> [...]
> +      ++ lib.optional config.services.hardware.bolt.enable plasma-thunderbolt
> +      ++ lib.optionals config.services.samba.enable [kdenetwork-filesharing pkgs.samba]
> +      ++ lib.optional config.services.xserver.wacom.enable wacomtablet
> +      ++ lib.optional config.services.flatpak.enable flatpak-kcm;
> +
> +    environment.pathsToLink = [
> +      # FIXME: modules should link subdirs of `/share` rather than relying on this
> +      "/share"

Wouldn't this be the chance to fix this even if it is lots of work?
