From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Sun, 04 Feb 2024 16:33:26 +0000
Message-ID: <277531.rc1477365679@nixpkgs.nixlore.dev>
In-Reply-To: <277531.patch.edd34bced4b7@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.patch.edd34bced4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1477365679
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    wayland
> +    wayland-protocols
> +  ];
> +
> +  mesonFlags = [
> +    (lib.mesonOption "sd-bus-provider" "libsystemd")
> +  ];
> +

Since the ranger wrapper is installed and [enabled out of the box](https://github.com/GermainZ/xdg-desktop-portal-termfilechooser/blob/71dc7ab06751e51de392b9a7af2b50018e40e062/src/core/config.c#L11), maybe fix the path:

```suggestion

  postPatch = ''
    # Allow using ranger out of the box without any configuration.
    substituteInPlace src/core/config.c \
      --replace-fail '"/usr/share/xdg-desktop-portal-termfilechooser/ranger-wrapper.sh"' '"${placeholder "out"}/share/xdg-desktop-portal-termfilechooser/ranger-wrapper.sh"'
  '';
```
