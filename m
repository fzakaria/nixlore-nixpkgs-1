From: "jerrygreen" <jerrygreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `networking.interfaces.<name>.wakeOnLan.policy` not working?
Date: Sun, 08 Jun 2025 00:38:59 +0000
Message-ID: <415213.c2954911074@nixpkgs.nixlore.dev>
In-Reply-To: <415213@nixpkgs.nixlore.dev>
References: <415213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415213#issuecomment-2954911074
X-GitHub-Login: jerrygreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For troubleshooting, you can run `wol <mac_address>` from another machine in local network, if it works – means this wakeOnLan «magic» policy works. If it doesn't wake up the device, well... Means it's disabled.

But even simpler way is to check it with ethtool and I mentioned earlier: `ethtool <your_network> | grep -i wake` on the machine you're trying to setup the waking policies. To find your network name and mac address, use `ip a`, nearby your ip address. Fortunately, [ethtool](https://search.nixos.org/packages?show=ethtool&from=0&size=50&sort=relevance&type=packages&query=ethtool) can be easily installed via nix packages.
