From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Thu, 08 Aug 2024 10:09:14 +0000
Message-ID: <324911.c2275448922@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2275448922
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * I was using grub prior to switching to systemd-boot, because I use mirroredBoots to mirror my EFI partitions across the two NVMe drives I mirror the root filesystem across for redudnancy. This isn't possible with systemd-boot, so it would be great to support grub if possible. That's something which can totally be handled in a different PR I think and I'd be happy to help get this working if it's possible. I know there's parts of the generations, bootspec and UKI approach which may be very tightly coupled to systemd-boot.

It's not a trivial thing to do, of course, but many things from the script could be ported to GRUB, though I imagine we'd need to use a lot more sed/awk, as I understand GRUB centralises entry information in a few files, unlike sd-boot which has one entry file per generation. Slightly altering the way we get the `$toplevel` path, changing the source from which we copy the entry information, and adjusting how we find out which entries there are should be all we need to do to support GRUB.

> * One big limitation in the module currently I feel is that it doesn't seem possible to specify domain configuration declaratively - there doesn't seem to be any way for me to specify the configuration of the domains which I intend to run on the machine, which means my only option is manually copying across domain configs to somewhere `xl` and `xendomains` can find them (like `/etc/xen`) but this doesn't feel very NixOS. I think renaming the `domains` config to `xenDomainsConfig` as it controls configuration for the `xendomains` systemd unit, and adding a new config section to just take a slice of key/value pairs with domain name and domain config (text), which would then be written out to /etc/xen and picked up by `xendomains` would address this. This of course could (and probably should) also be a separate PR as it's new functionality compared to the original Xen Dom0 module.

Yes! That's the end goal. It's not as simple as just writing a text file, of course, as I want a proper submodule interface, like the `containers.*` options. I've already begun drafting the `xl configuration` option type, which translates perfectly to Nix code, and `xen.domains` will eventually be used for not only the `xendomains` configuration, but also domUs.
