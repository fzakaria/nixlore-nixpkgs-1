From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `networking.interfaces.<name>.wakeOnLan.policy` not working?
Date: Sun, 15 Mar 2026 17:48:19 +0000
Message-ID: <415213.c4063495909@nixpkgs.nixlore.dev>
In-Reply-To: <415213@nixpkgs.nixlore.dev>
References: <415213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415213#issuecomment-4063495909
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing the same issue on current unstable:

```console
❯ cat /etc/systemd/network/40-enp16s0.link 
[Match]
OriginalName=enp16s0

[Link]
WakeOnLan=magic
❯ sudo ethtool enp16s0 | grep -i wake
	Supports Wake-on: pumbg
	Wake-on: d
```

I've checked that Wake on LAN is enabled in UEFI and that ErP is disabled.

Ping maintainer @rnhmjoj.

Update: After a quick `sudo systemctl reboot --firmware` to double-check UEFI, it now works!

```
❯ sudo ethtool enp16s0 | grep -i wake
	Supports Wake-on: pumbg
	Wake-on: g
```

And I verified `wakeonlan MAC` from another machine. 🥳 

I could've sworn I rebooted after deploying the initial change, but here we are. I'll add more info if I find any.
