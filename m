From: "r14c" <r14c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `networking.interfaces.<name>.wakeOnLan.policy` not working?
Date: Thu, 28 Aug 2025 17:53:33 +0000
Message-ID: <415213.c3234423042@nixpkgs.nixlore.dev>
In-Reply-To: <415213@nixpkgs.nixlore.dev>
References: <415213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415213#issuecomment-3234423042
X-GitHub-Login: r14c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing a similar issue on my setup (NixOS 25.05). I have set `networking.interfaces.enp35s0f0.wakeOnLan = { enable = true; policy = [ "magic ]; };` which produces the following `.link` file. I am also using systemd networkd specifically to manage my network.

```
cat /etc/systemd/network/40-enp35s0f0.link 
[Match]
OriginalName=enp35s0f0

[Link]
WakeOnLan=magic
```

However, I'm not seeing that config applied to my device.

```
ethtool enp35s0f0
Settings for enp35s0f0:
        Supported ports: [ TP ]
        Supported link modes:   100baseT/Full
                                1000baseT/Full
                                10000baseT/Full
                                2500baseT/Full
                                5000baseT/Full
        Supported pause frame use: Symmetric
        Supports auto-negotiation: Yes
        Supported FEC modes: Not reported
        Advertised link modes:  100baseT/Full
                                1000baseT/Full
                                10000baseT/Full
        Advertised pause frame use: Symmetric
        Advertised auto-negotiation: Yes
        Advertised FEC modes: Not reported
        Speed: 1000Mb/s
        Duplex: Full
        Auto-negotiation: on
        Port: Twisted Pair
        PHYAD: 0
        Transceiver: internal
        MDI-X: Unknown
        Supports Wake-on: umbg
        Wake-on: d
        Current message level: 0x00000007 (7)
                               drv probe link
        Link detected: yes
```

> Beware that only the first .link file is applied and that there is a 99-default.link. The name needs to be lexicographically smaller.
> https://wiki.debian.org/WakeOnLan#Enabling_WOL

Looking around I saw this warning, but I'm pretty sure 40 is lexicographically smaller than 99. Which means the config should be getting picked up. Maybe I have to enable WoL in the UEFI shell first?
