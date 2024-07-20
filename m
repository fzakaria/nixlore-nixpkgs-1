From: "JustTNE" <JustTNE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nat: Match iptables behavior with nftables, add externalIP check
Date: Sat, 20 Jul 2024 05:37:54 +0000
Message-ID: <277016.c2240934525@nixpkgs.nixlore.dev>
In-Reply-To: <277016@nixpkgs.nixlore.dev>
References: <277016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277016#issuecomment-2240934525
X-GitHub-Login: JustTNE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So... Trying to write these tests has me a little stuck with some unexpected behavior.

I wrote up a minimal test case where two machines in separate networks seem to be able to talk to each other completely without any iptables statements allowing them to do so.

This assumes a disabled firewall, but to me, it seems rather odd that the Linux kernel just goes "yeah that checks out"
 when two unconnected networks try to talk to each other while forwarding is enabled? Is this expected?
This test is from #279629, so at least someone put some thought into it being there for what I assume is a good reason?

Test file here:
[custom.txt](https://github.com/user-attachments/files/16318960/custom.txt)
Run with: `nix-build ./custom.txt`
