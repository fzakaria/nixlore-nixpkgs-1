From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Sun, 04 Feb 2024 16:15:42 +0000
Message-ID: <277531.rc1477351615@nixpkgs.nixlore.dev>
In-Reply-To: <277531.patch.727bfcd1e1ff@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.patch.727bfcd1e1ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1477351615
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portals/termfilechooser.nix b/nixos/modules/config/xdg/portals/termfilechooser.nix

Personally, I do not really see the point of the module.

There is not much of a difference between using it along with other necessary configuration:

```nix
xdg.portal = {
  enable = true;
  termfilechooser = {
    # Install the portal.
    enable = true;
    # Set it up.
    settings = {
      filechooser = {
        cmd = "/usr/share/xdg-desktop-portal-termfilechooser/ranger-wrapper.sh";
      };
    };
  };
  # Override the default filechooser portal.
  config = {
    my-random-wm = {
      default = [ "my-random-wm" "gtk" ];
      "org.freedesktop.impl.portal.FileChooser" = [ "xdg-desktop-portal-termfilechooser" ];
    };
  };
};
```

and just installing the portal explicitly.

```nix
xdg.portal = {
  enable = true;
  # Install the portal.
  extraPortals = [
    pkgs.xdg-desktop-portal-termfilechooser
  ];
  # Override the default filechooser portal.
  config = {
    my-random-wm = {
      default = [ "my-random-wm" "gtk" ];
      "org.freedesktop.impl.portal.FileChooser" = [ "xdg-desktop-portal-termfilechooser" ];
    };
  };
};
# Set it up.
environment.etc."xdg/xdg-desktop-portal-termfilechooser/config".text = ''
  [filechooser]
  cmd=/usr/share/xdg-desktop-portal-termfilechooser/ranger-wrapper.sh
'';
```
