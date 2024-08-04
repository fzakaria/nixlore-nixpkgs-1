From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configure Zerotier devicemap
Date: Sun, 04 Aug 2024 16:52:26 +0000
Message-ID: <332165.c2267603991@nixpkgs.nixlore.dev>
In-Reply-To: <332165@nixpkgs.nixlore.dev>
References: <332165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332165#issuecomment-2267603991
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the name of the interfaces created seem to be non-deducible from the network ID (and maybe non-deterministic?)

There's actually a mapping from the network ID to the interface name as defined in the zerotier code under [osdep/LinuxEthernetTap.cpp](https://github.com/zerotier/ZeroTierOne/blob/dev/osdep/LinuxEthernetTap.cpp).   It's deterministic except for the unlikely case of a name collision with another interface.

In case it's of interest to you, I had previously replicated this same logic in Nix in my personal configs, mostly for fun to see if I could do the hex math in Nix.   See the `ifrname` function from: https://github.com/danielfullmer/nixos-config/blob/05222bb666808b3330f060f49c044161e4e24b0d/profiles/zerotier.nix#L2-L43
