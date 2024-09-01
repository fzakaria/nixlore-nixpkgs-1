From: "BrainWart" <BrainWart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add support for custom menus in `iso-image.nix`
Date: Sun, 01 Sep 2024 04:21:10 +0000
Message-ID: <338738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338738
X-GitHub-Login: BrainWart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to see the ability to add custom menu entries in the installer.

Suggestion:
```nix
isoImage.grubMenu = [
  { title = "My Custom Menu Item";
    type = "menuentry";
    config = pkgs.writeText "custom-grub-menu" ''
      linux ...
      initrd ...
      devicetree ...
    '';
  }
  { title = "My Custom Submenu";
    type = "submenu";
    config = pkgs.writeText "custom-grub-submenu" ''
      menuentry 'custom item 1' {
        ...
      }
      ...
    '';
  }
];
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338738
