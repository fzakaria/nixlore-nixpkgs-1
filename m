From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: add devicetree support
Date: Wed, 25 Jun 2025 22:11:48 +0000
Message-ID: <396334.c3006390612@nixpkgs.nixlore.dev>
In-Reply-To: <396334@nixpkgs.nixlore.dev>
References: <396334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396334#issuecomment-3006390612
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, for the Snapdragon ecosystem that's my longer term plan, using https://github.com/TravMurav/dtbloader. Integrating that will probably be more work, and in the meantime I am using this as a solution, since we already have the `hardware.deviceTree` option anyway.

But I would think that integrating a Snapdragon-specific device tree auto-detector into the upstream ISO build would be even less well received, what's your opinion on that? (This PR is at least generic in the sense that it makes sense for any kind of devicetree based device, even if the built ISO itself is device specific.)

While we are discussing this, what would be your idea for setting the devicetree for the installed system? One idea I have is to teach `nixos-generate-config` to put the devicetree in the hardware config (e.g. detect which devicetree the ISO booted with). One issue this would solve is that if we wanted to use dtbloader for the installed system we would have to integrate it with every possible bootloader the user could want, whereas the ISO is guaranteed to use GRUB.
