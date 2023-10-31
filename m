From: "khaled" <khaled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nftables firewall blocks requests to dnsmasq DHCP
Date: Tue, 31 Oct 2023 03:04:37 +0000
Message-ID: <263359.c1786364689@nixpkgs.nixlore.dev>
In-Reply-To: <263359@nixpkgs.nixlore.dev>
References: <263359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263359#issuecomment-1786364689
X-GitHub-Login: khaled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not enabling/disabling nftables explicitly, but I started running into this issue after updating my system from a nixpkgs-unstable rev from around 8/30 to one from 9/15.  The workaround of setting `networking.firewall.trustedInterfaces = [ "lxdbr0" "virbr0" ];` worked for me.

It seems that I *am* using nftables, since `iptables --version` yields `iptables v1.8.9 (nf_tables)`. 

But perplexingly, `nixosConfigurations.myhost.config.networking.nftables.enable`  evaluates to `false` in `nix repl`.  Not sure what that means.
