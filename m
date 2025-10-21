From: "folliehiyuki" <folliehiyuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: no internet on `networking.nftables.enable`
Date: Tue, 21 Oct 2025 17:21:24 +0000
Message-ID: <416031.c3428015043@nixpkgs.nixlore.dev>
In-Reply-To: <416031@nixpkgs.nixlore.dev>
References: <416031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416031#issuecomment-3428015043
X-GitHub-Login: folliehiyuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this in my own NixOS configuration. The 2nd block is only needed if you also set `networking.firewall.filterForward = true`. You don't need to trust the interface.

```nix
networking.firewall.interfaces."virbr*".allowedTCPPorts = [ 53 ];
networking.firewall.interfaces."virbr*".allowedUDPPorts = [ 53 67 547 ];

networking.firewall.extraForwardRules = ''
  iifname "virbr*" oifname { eth0, wlan0 } accept
  oifname "virbr*" iifname { eth0, wlan0 } accept
'';
```
