From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: drop scripted initrd networking
Date: Sat, 13 Jul 2024 08:42:51 +0000
Message-ID: <287043.c2226824783@nixpkgs.nixlore.dev>
In-Reply-To: <287043@nixpkgs.nixlore.dev>
References: <287043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287043#issuecomment-2226824783
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't, see

I've looked at it on my system and it's empty:
```
nix-repl> nixosConfigurations.myhost.config.boot.initrd.systemd.network.enable
true

nix-repl> nixosConfigurations.myhost.config.boot.initrd.network.enable
false

nix-repl> nixosConfigurations.myhost.config.networking.useNetworkd
true

nix-repl> nixosConfigurations.myhost.config.systemd.network.units
{ "40-br0.netdev" = { ... }; "40-br0.network" = { ... }; "40-eno1.network" = { ... }; "40-enp3s0.network" = { ... }; "50-tailscale.network" = { ... }; }

nix-repl> nixosConfigurations.myhost.config.boot.initrd.systemd.network.units
{ }
```

Looks like you're using a `link` file to [set a mac address](https://github.com/chayleaf/dotfiles/blob/543611983cd66449378ada55e33d6d0bff7a6e55/system/devices/radxa-rock5a-server.nix#L47), [you can do it in a `network` file](https://www.freedesktop.org/software/systemd/man/latest/systemd.network.html#MACAddress=1) instead
