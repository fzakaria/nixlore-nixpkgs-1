From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Flatpak: NixOS-integrated Flatpak package management
Date: Thu, 10 Oct 2024 14:20:17 +0000
Message-ID: <347605.rc1795544037@nixpkgs.nixlore.dev>
In-Reply-To: <347605.patch.6f3177c98c29@nixpkgs.nixlore.dev>
References: <347605@nixpkgs.nixlore.dev> <347605.patch.6f3177c98c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347605#discussion_r1795544037
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/flatpak.nix b/nixos/modules/services/desktops/flatpak.nix
> @@ -1,7 +1,47 @@
> [...]
> +      if ! ${flatpakCommand} info "$pkg" &>/dev/null; then
> +        echo "Installing Flatpak package: $pkg"
> +        ${flatpakCommand} install --assumeyes flathub "$pkg"
> +      ${lib.optionalString cfg.automaticUpdates ''
> +      else
> +        echo "Updating Flatpak package: $pkg"
> +        ${flatpakCommand} update --assumeyes "$pkg"
> +      ''}

Isn't this duplicated with line 39 to 41?
