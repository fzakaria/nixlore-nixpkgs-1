From: "bonds" <bonds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: vudials
Date: Mon, 02 Sep 2024 17:16:25 +0000
Message-ID: <330540.c2325121500@nixpkgs.nixlore.dev>
In-Reply-To: <330540@nixpkgs.nixlore.dev>
References: <330540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330540#issuecomment-2325121500
X-GitHub-Login: bonds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm slowly learning enough nix to help out with that someday @jacob-alford :) I've got:

1. vudials running [as a systemd service](https://github.com/bonds/dotfiles/blob/6301899ab35f57a5f7a3255d0d2085e3f7dcf2ae/.config/nix/nixos/services.nix#L113)
1. a [script that monitors](https://github.com/bonds/dotfiles/blob/main/bin/linux/vu1) cpu, gpu, mem, and disk and pushes that to the vudials service every couple seconds
1. a [systemd service that](https://github.com/bonds/dotfiles/blob/6301899ab35f57a5f7a3255d0d2085e3f7dcf2ae/.config/nix/nixos/services.nix#L125) runs my monitoring script
1. nixos [config that turns all of this on](https://github.com/bonds/dotfiles/blob/6301899ab35f57a5f7a3255d0d2085e3f7dcf2ae/.config/nix/nixos/services.nix#L150) when booting and waking from sleep
1. [nixos config that turns all of this off](https://github.com/bonds/dotfiles/blob/6301899ab35f57a5f7a3255d0d2085e3f7dcf2ae/.config/nix/nixos/configuration.nix#L218) when sleeping the computer
1. I rotated the secret ([1](https://github.com/SasaKaranovic/VU-Server/blob/62a405972c629858085cf17ec5e3d2b110a34581/config.yaml#L6) [2](https://github.com/SasaKaranovic/VU-Server/blob/62a405972c629858085cf17ec5e3d2b110a34581/www/assets/js/vu1_gui_root.js#L1)) in my copy of the source vudials repo so my copy is NOT using the default secret...
1. and I [store](https://github.com/bonds/dotfiles/blob/6301899ab35f57a5f7a3255d0d2085e3f7dcf2ae/.config/nix/nixos/configuration.nix#L117) and [retrieve](https://github.com/bonds/dotfiles/blob/6301899ab35f57a5f7a3255d0d2085e3f7dcf2ae/bin/linux/vu1#L5) my secret key for my vu1's api using [agenix](https://github.com/ryantm/agenix) so I and everyone else can share configs without too much security risk

So far it feels pretty nice, it works, I'm enjoying it and nerds like me that walk by my desk are impressed. :D
