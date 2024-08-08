From: "digitalrane" <digitalrane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xen: refactor dom0 configuration
Date: Thu, 08 Aug 2024 07:29:48 +0000
Message-ID: <324911.c2275138180@nixpkgs.nixlore.dev>
In-Reply-To: <324911@nixpkgs.nixlore.dev>
References: <324911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324911#issuecomment-2275138180
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `gawk` itself is fine, I believe. I wanted to avoid `perl` because eventually the goal is to switch to perl-less NixOS systems, that's why there's so much work on slowly deprecating the perl scripts for building users, rebuilding the system or activating NixOS.
> 
> Also, if you're willing, I'd appreciate a review on the module options and Nix configuration implementation. So far, only the boot part of this PR was reviewed, and this is my very first module, so there's bound to be mistakes.

No problem! TL;DR - I was able to get a Xen host running using this module, and the work you've done on the module is fantastic from my perspective - it was very easy to work out from the module documentation what each setting did, and you've also added the appropriate configuration for deprecating and renaming redundant/changed settings.

To give some more feedback on my experience setting this up, let me elaborate on my process & thoughts a bit more -

I spent some time getting a system running with this PR on a rack server and configured systemd-boot & xen. I did have to change from grub to systemd-boot as expected, and I think it maybe was not super obvious without looking at the module source that this was needed, until of course I got an error that only systemd-boot was supported 😄 - I think the changes to the module make sense, and they definitely work - I have a running Xen dom0 running NixOS and all the relevant commands for interacting with the hypervisor seem to work. I also tested with ZFS and that seems to work as well, which is great because my production FreeBSD/Xen host machine uses ZFS zvols for domain storage.

A couple of bits of feedback I noticed whilst getting this running:
 * I was using grub prior to switching to systemd-boot, because I use `mirroredBoots` to mirror my EFI partitions across the two NVMe drives I mirror the root filesystem across for redudnancy. This isn't possible with systemd-boot, so it would be great to support grub if possible. That's something which can totally be handled in a different PR I think and I'd be happy to help get this working if it's possible. I know there's parts of the generations, bootspec and UKI approach which may be very tightly coupled to systemd-boot.
 * One big limitation in the module currently I feel is that it doesn't seem possible to specify domain configuration declaratively - there doesn't seem to be any way for me to specify the configuration of the domains which I intend to run on the machine, which means my only option is manually copying across domain configs to somewhere `xl` and `xendomains` can find them (like `/etc/xen`) but this doesn't feel very NixOS. I think renaming the `domains` config to `xenDomainsConfig` as it controls configuration for the `xendomains` systemd unit, and adding a new config section to just take a slice of key/value pairs with domain name and domain config (text), which would then be written out to /etc/xen and picked up by `xendomains` would address this. This of course could (and probably should) also be a separate PR as it's new functionality compared to the original Xen Dom0 module.
