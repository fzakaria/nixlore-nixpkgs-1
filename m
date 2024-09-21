From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: missing Xen Hypervisor chapter
Date: Sat, 21 Sep 2024 12:39:16 +0000
Message-ID: <343391.c2365172295@nixpkgs.nixlore.dev>
In-Reply-To: <343391@nixpkgs.nixlore.dev>
References: <343391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343391#issuecomment-2365172295
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The network setup may open up to diversity. For example one may consider the default scripted networking versus systemd-networkd, or choose between the built-in bridge of Linux, and OpenVSwitch. Also, I don't know if networkd and OVS are having questionable support with each other.

Another question is, the user might have different needs on their networking:
- Create the bridge, add the primary physical interface into the bridge, connect VIFs of DomUs onto this bridge, Dom0's IP addresses are on the bridge, Dom0 and DomUs in the same L2 network (Default behavior of XCP-ng/Citrix, VMware ESXi, Proxmox, suitable for provisioning a bunch of VM servers)
- Create the bridge, give the bridge it's own subnet and IP address, provide IP forwards/NAT/DNS into the network. (Default behavior of VMware Workstation/Fusion, VirtualBox, suitable for performing tests or running different OSes on a desktop environment.)  

I believe the old Dom0 module performs the second one. The first one can cover both needs and reduces the complexity of network stack on Dom0, but may need careful setup to avoid disrupting the main network.
