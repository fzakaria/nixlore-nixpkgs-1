From: "duament" <duament@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-firewall-tool: add nftables support
Date: Tue, 19 Dec 2023 10:15:46 +0000
Message-ID: <275126.c1862482818@nixpkgs.nixlore.dev>
In-Reply-To: <275126@nixpkgs.nixlore.dev>
References: <275126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275126#issuecomment-1862482818
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with [#275126 (review)](https://github.com/NixOS/nixpkgs/pull/275126#pullrequestreview-1785884754) to split out the required changes in the firewall module to the changes in the `nixos-firewall-tool`. The changes in the nftables module look quite sensible without `nixos-firewall-tool` too and I would like give people the options to discuss this separately. We can merge both PRs one after another later.

You're right. I created #275371 for the firewall module change.

> Regarding your change at `nixos-firewall-tool` I'm not sure yet if it is a good idea to maintain two similarly looking programs as two different code bases.
> 
> Future changes in script can break CLI command compatibility with the other. Is this even a requirement?
> 
> Passing the backend as a package option causes `nix-shell` or `nix shell` commands or using it in `${pkgs.nixos-firewall-tool}` to always bring up the iptables version. This can lead to problems when integrating it into scripts for example. Do we care about this or should users rely on having the script in their path?

I guess we can support both backends in one script and determine which one to use at runtime. Just check if `iptables` or `nft` command is in PATH? In this way, we don't need runtimeInputs any more. It also avoid the version mismatch problem.
