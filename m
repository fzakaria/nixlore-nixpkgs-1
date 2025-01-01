From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owmods-gui: init at 0.15.0
Date: Wed, 01 Jan 2025 04:35:32 +0000
Message-ID: <369213.rc1900320178@nixpkgs.nixlore.dev>
In-Reply-To: <369213.patch.5812c8fb3d5a@nixpkgs.nixlore.dev>
References: <369213@nixpkgs.nixlore.dev> <369213.patch.5812c8fb3d5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369213#discussion_r1900320178
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ow/owmods-gui/package.nix b/pkgs/by-name/ow/owmods-gui/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = "outer-wilds-mod-manager";
> +      exec = "outer-wilds-mod-manager %u";
> +      icon = "outer-wilds-mod-manager";
> +      desktopName = "Outer Wilds Mod Manager";
> +      categories = [ "Game" ];
> +      comment = meta.description;

Changing meta should never cause rebuilds (try moving the description to a variable in a let in, and assign both the desktop item comment and meta.description to it)
