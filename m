From: "hehongbo" <hehongbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Xen Orchestra
Date: Thu, 29 Aug 2024 08:33:02 +0000
Message-ID: <301991.c2317022091@nixpkgs.nixlore.dev>
In-Reply-To: <301991@nixpkgs.nixlore.dev>
References: <301991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301991#issuecomment-2317022091
X-GitHub-Login: hehongbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> before July, Nixpkgs had Xen 4.15, which was EOL and vulnerable to a number of XSAs. I don't really see the usability of XO outside of managing a Xen host, so it doesn't make much sense for a package request for XO to be opened before Xen itself.

That's kind of okay I guess, Xen Orchestra is mainly for managing XenServer (XCP-ng or Citrix, correct me from wrong), and I can imagine those who need XO available in Nixpkgs might be the one:

- Have XCP-ng/Citrix as the very bottom of their infrastructure, which has a CentOS-based Dom0 and those high-level toolstack.
- Running NixOS on above as DomU or somewhere else within the same network.
- Wants to run Xen Orchestra to manage their XCP-ng/Citrix host or cluster but does not want a dedicated DomU to run XO as a virtual appliance (a.k.a XOA).

So a package request on XO might still be somehow meaningful for those use cases, even before the Xen package itself and the Dom0 module become ready (which your contributions go into in the past few months). Also, given the complexity of XenServer, I might question if there are many people trying to build the entire thing with Xen and XAPI from scratch on a NixOS Dom0, which XO might be able to talk to.

> NixOS has some questionable support for being a PV(H) guest.

NixOS is okay to run as a PVH DomU, with the main obstacle being #121514. There is a real-world example of a hosting provider deploying PVH guests at scale and they also mentioned NixOS in their [wiki](https://tools.bitfolk.com/wiki/PVH#NixOS). PV is a little bit more problematic because the PV variant of GRUB binary cannot load a zstd-compressed kernel image (changing that requires prolonged build time on kernel). And most importantly, PVH is not supported by XCP-ng currently, and that's why I'm moving away to look for a more customized Xen and Dom0 setup.
