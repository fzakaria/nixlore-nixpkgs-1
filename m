From: "MartenBE" <MartenBE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: Can't open files
Date: Thu, 05 Jun 2025 12:45:24 +0000
Message-ID: <379277.c2944119773@nixpkgs.nixlore.dev>
In-Reply-To: <379277@nixpkgs.nixlore.dev>
References: <379277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379277#issuecomment-2944119773
X-GitHub-Login: MartenBE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem: launching nautilus from wofi had only the browser in the "Open with menu" menu, but launching nautilus from terminal worked fine and could access all available programs.

I have added 

```
exec dbus-update-activation-environment --systemd PATH
```

to `~/.config/sway/config`, which fixed my problems.
I've added it above `include /etc/sway/config.d/*` which was already present in my config`.

Perhaps it should be added upstream in https://github.com/NixOS/nixpkgs/blob/2c8c54ac2176d8201d8c97b23d8c0d06b303e704/nixos/modules/programs/wayland/sway.nix#L163 ? I am no DBus expert. Tagging the NixOS Sway maintainers for some input: @primeos @Synthetica9
