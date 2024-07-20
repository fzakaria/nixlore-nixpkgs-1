From: "JustTNE" <JustTNE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nat: Match iptables behavior with nftables, add externalIP check
Date: Sat, 20 Jul 2024 06:44:41 +0000
Message-ID: <277016.c2240962650@nixpkgs.nixlore.dev>
In-Reply-To: <277016@nixpkgs.nixlore.dev>
References: <277016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277016#issuecomment-2240962650
X-GitHub-Login: JustTNE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to replicate this with the firewall enabled on the router as well:
[custom.txt](https://github.com/user-attachments/files/16319109/custom.txt)

This means a device from outside the network is indeed able to access any other network connected to the router it seems, unless I'm missing something?? I would appreciate some pointers for sure.

For now, for the purposes of this pull request, I'm going to solve the one issue this pull request is supposed to solve and put solving the other issues on the to-do list...

Edit:
I found [this](https://github.com/moby/moby/issues/14041) rather detailed discussion on the moby/docker GitHub discussing this issue, seems like it is only relevant if a malicious actor has L2 access to the machine used as a NAT router, which isn't ideal, but nowhere near as big of a deal as I thought it was. I'm going to ignore this issue in the tests.
