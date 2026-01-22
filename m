From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Hetzner Cloud image builder
Date: Thu, 22 Jan 2026 09:17:25 +0000
Message-ID: <375551.c3783355080@nixpkgs.nixlore.dev>
In-Reply-To: <375551@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551#issuecomment-3783355080
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think it fits the criteria outlined by the questions in https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package? Because at least at first glance, that's not obvious to me. There are multiple tools in nixpkgs to handle "ec2-style metadata". Why can't we use e.g. cloud-init or a similar tool here? What's the argument for a bespoke solution here?

Thanks for pointing this out.

It does look like cloud-init may be capable of generating unit files for systemd-networkd with some configuration, but I was also under the impression cloud-init was frowned upon in NixOS ([see docs, for example](https://github.com/NixOS/nixpkgs/blob/37104d4a94ff2987ecf4cb962895414726244d47/nixos/modules/services/system/cloud-init.nix#L39-L46)).

Another thing I wanted to avoid was a Python dependency. Though Python is hard to avoid in NixOS in general. With nixos-rebuild-ng in Python, probably means making the system non-switchable is required.

I couldn't find any other alternatives. The format used by Hetzner is the cloud-init network config format v1, but I don't know of other tools that handle that format.

We also use the tool to set the hostname, set ssh authorized keys, and write out user data if requested. I haven't looked at how cloud-init may handle those tasks.

As for the criteria, it's probably grey area. The package is not NixOS specific and usable in any systemd distro, but then nobody does. It's small enough that it doesn't need a lot of maintenance, but is maintained. It doesn't have a lot of security impact, especially when used as intended on Hetzner (because only then I'd consider its input trusted), but does depend on HTTP and YAML parsers.
