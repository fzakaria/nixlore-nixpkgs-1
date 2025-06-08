From: "jerrygreen" <jerrygreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `networking.interfaces.<name>.wakeOnLan.policy` not working?
Date: Sun, 08 Jun 2025 00:33:14 +0000
Message-ID: <415213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415213
X-GitHub-Login: jerrygreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This option [networking.interfaces.\<name\>.wakeOnLan.policy](https://search.nixos.org/options?channel=25.05&show=networking.interfaces.%3Cname%3E.wakeOnLan.policy&from=0&size=50&sort=relevance&type=packages&query=wakeOnLan) gives me this result:
```
~> ethtool enp1s0 | grep -i wake
        Supports Wake-on: pumbg
        Wake-on: d
```
While I was expecting this:
```
~> ethtool enp1s0 | grep -i wake
        Supports Wake-on: pumbg
        Wake-on: g
```
"g" is for "magic", – and it is the default in NixOS, it doesn't work:

https://github.com/NixOS/nixpkgs/blob/4792576cb003c994bd7cc1edada3129def20b27d/nixos/modules/tasks/network-interfaces.nix#L402

I tried setting this option explicitly, and it still doesn't do anything. I have to manually run `ethtool -s enp1s0 wol g` to actually change it to "magic" – then the network works properly fine (in this «magic» mode), but the entire sense of NixOS is that I don't have to run some random linux commands, right? Everything should be configured in nixos config. So, it seems like a bug.

- NixOS 24.05
- nix-shell (Nix) 2.18.8

P.S. For the random wonderers, this network setting is needed to remotely wake up devices. `d` means disabled, so I need this set to `g` (stands for _magic_), [more info here](https://www.freedesktop.org/software/systemd/man/latest/[systemd.link](https://www.freedesktop.org/software/systemd/man/latest/systemd.link.html#WakeOnLan=).html#WakeOnLan=)
P.P.S. I think it's my first issue on NixOS so please be patient with me, if I misunderstood something, although I'm pretty sure (99%) it's bug.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/415213
