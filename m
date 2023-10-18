From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-image: remove populateFirmwareCommands in favor of firmwarePartitionContents
Date: Wed, 18 Oct 2023 22:23:38 +0000
Message-ID: <261857.c1769494572@nixpkgs.nixlore.dev>
In-Reply-To: <261857@nixpkgs.nixlore.dev>
References: <261857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261857#issuecomment-1769494572
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Long infodump, sorry...

Don't hesitate to ask for more precisions.

#### About the SD card build API

The SD card building API should be considered semi-private and fine enough to break (with proper `mkRemovedOption` use).

So this change here ***is generally acceptable***, as long as it's not plumbed for any automatic updating, nor recommended to automatically plumb by end-users.

Having better semantics for the different bits involved here is a general win, I guess.


#### About automatically updating firmware

I've had the discussion a couple of times about automatically updating the firmware, and the situation is kinda hard.

This is something that lives outside of the lifecycle of generations; in other words, you cannot use the generations menu to go back to a previously working generation, *when* things break.

“But the bootloader has that problem too!” might be your first instinct. It's true. But it's also the *boundary* at which ***NixOS*** operates. Anything that runs prior to or the bootloader depends on outside of the lifecycle of generations is a no-go zone. And the bootloader is managed only because of the implicit requirements of it existing for the lifecycle of generations to even be a thing.

Now, all of that is thinking *generally*, this includes your boring standard Laptop UEFI firmware, and other spicier options.

The overall way we should support such things is by supporting standard (enough) methods to update firmware. The example here is fwupd/LVFS.

#### About board-specific hacks and workarounds

It would be undesirable to *add* again specific patterns for a given board. Here the Raspberry Pi.

Like alluded to previously, we should aim to support "standard" methods to manage those bits. So no, we shouldn't *add* any at this point in time. The aim should be to, at some point, drop this, but it's not planned for the near future.

[As hinted previously](https://discourse.nixos.org/t/planning-for-a-better-nixos-on-arm-and-other-non-x86-64-systems/15346) (if you read between the lines) we should aim to support *composing* the "base" NixOS system on top of external projects (any one of them!) rather than pre-bake device-specific images.

This holds for all ecosystems, not specific to Raspberry Pi, nor for ARM.



#### About this particular example and the future

Things are in motion with Tow-Boot to make it well-supported *generally* with fwupd/LVFS.

This would include the Raspberry Pi family of devices, in the future.

So, *one way* to have this all work will be a future where NixOS has no knowledge of the Raspberry Pi firmware or that it needs to be updated, but instead relies on an external Platform Firmware provider, and then fwupd/LVFS to update the platform firmware, irrespective of the board. (But not limited to a specific one!)
