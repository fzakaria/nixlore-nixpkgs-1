From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome collides with pipewire
Date: Fri, 07 Jun 2024 08:02:12 +0000
Message-ID: <317754.c2154306828@nixpkgs.nixlore.dev>
In-Reply-To: <317754@nixpkgs.nixlore.dev>
References: <317754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317754#issuecomment-2154306828
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in the first case, disable pulseaudio:

```nix
hardware.pulseaudio.enable = false;
```

in the second case, you enabled flatpak:

https://gitlab.com/betalars/hier-gibt-es-nix-zu-sehen/-/blob/master/configuration.nix?ref_type=heads#L187

hence the error tells you the prerequisite option to set:

```nix
xdg.portal.enable = true;
```

and if you enable some wayland compositor or DE, that should be enabled for you already. For example, with gnome:

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/x11/desktop-managers/gnome.nix#L283
