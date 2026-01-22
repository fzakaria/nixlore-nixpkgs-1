From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Hetzner Cloud image builder
Date: Thu, 22 Jan 2026 13:16:23 +0000
Message-ID: <375551.c3784370712@nixpkgs.nixlore.dev>
In-Reply-To: <375551@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551#issuecomment-3784370712
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It does look like cloud-init may be capable of generating unit files for systemd-networkd with some configuration, but I was also under the impression cloud-init was frowned upon in NixOS ([see docs, for example](https://github.com/NixOS/nixpkgs/blob/37104d4a94ff2987ecf4cb962895414726244d47/nixos/modules/services/system/cloud-init.nix#L39-L46)).

The source you link is a single 12-year old comment, not a statement backed by any form of wider consensus. It also does not claim cloud-init was "frowned upon" but states limitations of run-time configuration in NixOS - the very same limitations do apply to your tool as well as far as I can see.

> Another thing I wanted to avoid was a Python dependency. Though Python is hard to avoid in NixOS in general. With nixos-rebuild-ng in Python, probably means making the system non-switchable is required.

Correct: With the exception of specialized appliances, python is generally part of any modern nixos closure so avoiding it seems like a moot point here.

> We also use the tool to set the hostname, set ssh authorized keys, and write out user data if requested. I haven't looked at how cloud-init may handle those tasks.

Yes, cloud-init can handle all of those. Hetzners official images for various distros do use it

> As for the criteria, it's probably grey area.

Sorry, I really do appreciate the effort you are putting into this - but I don't think the question below can be answered positively at time of packaging tbh. I think it would be preferable to leave it out and either default to cloud-init (or any other pre-existing solution) or to leave ipv6 configuration to the user at this time.

`How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. `
