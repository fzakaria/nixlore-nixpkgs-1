From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `hardware.pulseaudio.enable` defaults to false, but I get assertion error if I remove the explicitly-set option from configuration file.
Date: Mon, 16 Oct 2023 10:22:53 +0000
Message-ID: <261320.c1764168757@nixpkgs.nixlore.dev>
In-Reply-To: <261320@nixpkgs.nixlore.dev>
References: <261320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261320#issuecomment-1764168757
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are not explicitely enabling pulseaudio, likely something else does.

A lot of desktop environments seem to enable pulseaudio by default:

```
$ git grep -l 'pulseaudio.enable = mkDefault true'
nixos/modules/services/x11/desktop-managers/budgie.nix
nixos/modules/services/x11/desktop-managers/cinnamon.nix
nixos/modules/services/x11/desktop-managers/deepin.nix
nixos/modules/services/x11/desktop-managers/gnome.nix
nixos/modules/services/x11/desktop-managers/pantheon.nix
```

If pipewire can act as substitute of pulseaudio, maybe it would be possible to generalise these settings such that pulseaudio is enabled only if pipewire isn't.  On the other hand, I'm not sure whether desktop environemnts should care about the conflict of pulseaudio and pipewire.
