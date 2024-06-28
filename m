From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] xorg.*: add licensing information
Date: Fri, 28 Jun 2024 08:31:40 +0000
Message-ID: <322521.rc1658352775@nixpkgs.nixlore.dev>
In-Reply-To: <322521.patch.544871ea734c@nixpkgs.nixlore.dev>
References: <322521@nixpkgs.nixlore.dev> <322521.patch.544871ea734c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322521#discussion_r1658352775
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -1,109 +1,727 @@
> [...]
> +    };
> +  });
> +
> +  fontcursormisc = prev.fontcursormisc.overrideAttrs (attrs: {
> +    meta = attrs.meta // {
> +      # whatever this is supposed to mean:
> +      # "These ""glyphs"" are unencumbered"
> +      license = lib.licenses.unfree;

Pretty standard *ye olde style* somewhere‐between‐permissive‐and‐public‐domain notice. Probably not even copyrightable in the country of origin (remember that typefaces and bitmap fonts are considered too functional to copyright in the US).

You should cross‐reference all of these you can with [Fedora’s package specification](https://src.fedoraproject.org/rpms/xorg-x11-fonts/blob/21908b7629fd3c15cf24b8f0fb63a221e0a3d655/f/xorg-x11-fonts.spec); in this case:

```
# SPDX: LicenseRef-Fedora-UltraPermissive
Source16:   https://www.x.org/pub/individual/font/font-cursor-misc-1.0.3.tar.bz2
```
