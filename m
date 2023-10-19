From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-image: remove populateFirmwareCommands in favor of firmwarePartitionContents
Date: Thu, 19 Oct 2023 21:39:26 +0000
Message-ID: <261857.c1771743066@nixpkgs.nixlore.dev>
In-Reply-To: <261857@nixpkgs.nixlore.dev>
References: <261857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261857#issuecomment-1771743066
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is pretty weird that our multiplatform/generic images are at the same time RPi specific. I wouldn't go as far as removing SD card images and the tooling since it is very useful (and widely used I think) but removing RPi specifics from generic images is a good idea.

There is one main reason for this: it's because it is otherwise *really inconvenient* to add the Platform Firmware for the Raspberry Pi after the fact. Most other platforms, at worse, "just" look at specific offsets on the same storage device, so you can "just" splat the platform firmware there if you don't have better options... But the Raspberry Pi requires a "real" partition. So adding it after the fact requires steps that are way harder to get right.

But you're right, and this is where I want to go: Have it all be agnostic.

Though you might be thinking about it thinking that "we want a generic SD card image"... We might not (but still provide useful tooling for end-users).

The ideal solution here is to *always* rely on a "manual" install method to the target storage, rather than pre-baked filesystems, as those have various issues down the line. So the actual goal is to "stop providing generic SD images" altogether, and instead rely solely on generic standards-based boot methods, e.g. UEFI.

So the "ideal" (realistic) future for Raspberry Pi (and other platforms without dedicated storage for the platform firmware) would be:

 - Acquire a platform firmware [EDKII, Tow-Boot, U-Boot, unimportant]
 - Write SD card with that platform firmware
 - Write USB drive with UEFI iso
 - Boot with both inserted
 - Install to SD card taking care of leaving the platform firmware stuff intact

Now, that doesn't help for "large scale deployment of images", but this is the kind of problem that is not ARM-specific nor Raspberry Pi specific, and require better semantics around producing disk images within NixOS :).
