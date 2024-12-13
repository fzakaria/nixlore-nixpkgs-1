From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking `wakeOnLan` broken networkd DHCP
Date: Fri, 13 Dec 2024 07:34:18 +0000
Message-ID: <339082.c2540782012@nixpkgs.nixlore.dev>
In-Reply-To: <339082@nixpkgs.nixlore.dev>
References: <339082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339082#issuecomment-2540782012
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Majiir I believe patched in the most recent functionality to nixos/modules/tasks/network-interfaces.nix regarding this.  Looking at that code, I see it defining this:

```
# cat /etc/systemd/network/40-enp2s0f0.link
[Match]
OriginalName=enp2s0f0

[Link]
WakeOnLan=magic
```

But that clearly isn't working, presumably because I'm not actually using systemd-networkd I assume.  But I'm unsure where it was being set otherwise previously.  I don't see any obvious difference in the wakeOnLan option appearing in nixpkgs from the November time frame, so I'm guessing it was something else somewhat more indirect that changed that has broken this.
