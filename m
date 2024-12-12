From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking `wakeOnLan` broken networkd DHCP
Date: Thu, 12 Dec 2024 08:15:13 +0000
Message-ID: <339082.c2538121260@nixpkgs.nixlore.dev>
In-Reply-To: <339082@nixpkgs.nixlore.dev>
References: <339082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339082#issuecomment-2538121260
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems more widespread even than your description.  I just ran into this problem on four identical systems where I'm using the default value of `true` for `networking.useDHCP`, I'm not using `networking.useNetworkd` as you are and all four systems have `networking.interfaces.enp2s0f0.wakeOnLan.enable` set to `true`, per my unified flake at https://arrakis.bitgnome.net/nipsy/git/nix/tree/hosts/jupiter/default.nix#n43 (the other three are saturn, uranus and neptune).  But all four show it disabled:

```
# uname -a
Linux jupiter 6.12.4 #1-NixOS SMP PREEMPT_DYNAMIC Mon Dec  9 09:41:16 UTC 2024 x86_64 GNU/Linux

# ethtool enp2s0f0 | grep -i wake-on | tail -1
        Wake-on: d
```

So it seems the wakeOnLan option in general might be having some problems at the moment.  However, I know this was all working as recently as November 13 as I blogged about this exact feature ( https://nipsy.bitgnome.net/blog/2024/11/13/NixOS-laptop-homelab/ ).  Something has changed between now and then.
