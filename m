From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-image: remove populateFirmwareCommands in favor of firmwarePartitionContents
Date: Thu, 19 Oct 2023 10:51:28 +0000
Message-ID: <261857.c1770560554@nixpkgs.nixlore.dev>
In-Reply-To: <261857@nixpkgs.nixlore.dev>
References: <261857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261857#issuecomment-1770560554
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> The SD card building API should be considered semi-private and fine enough to break (with proper `mkRemovedOption` use).
> 
> So this change here _**is generally acceptable**_, as long as it's not plumbed for any automatic updating, nor recommended to automatically plumb by end-users.
> 
> Having better semantics for the different bits involved here is a general win, I guess.

Thanks for the pointers, updated to deprecate the old option. I'm not sure if it warrants a changelog entry since the deprecation message you get is pretty good I think.

> #### About automatically updating firmware
> 
> I've had the discussion a couple of times about automatically updating the firmware, and the situation is kinda hard.
> 
> This is something that lives outside of the lifecycle of generations; in other words, you cannot use the generations menu to go back to a previously working generation, _when_ things break.
> 
> “But the bootloader has that problem too!” might be your first instinct. It's true. But it's also the _boundary_ at which _**NixOS**_ operates. Anything that runs prior to or the bootloader depends on outside of the lifecycle of generations is a no-go zone. And the bootloader is managed only because of the implicit requirements of it existing for the lifecycle of generations to even be a thing.
> 

Good point, I've stripped the commit message of hints about automated firmware updates as we can figure that out later. It is probably better to not try to have a fully automated solution and instead opt for semi-automated one - i.e. having a script in path that can be called manually to perform the update. Not quite sure where should this live for now (getting back to this it surely is `nixos-hardware` in case of RPi or specific board support projects living outside of `nixpkgs`).

> Now, all of that is thinking _generally_, this includes your boring standard Laptop UEFI firmware, and other spicier options.
> 

I'm currently trying to do something similar for old Lenovo X200 running coreboot where the update mechanism is using `flashrom` :smiley: so I'll think about that some more for sure.

> The overall way we should support such things is by supporting standard (enough) methods to update firmware. The example here is fwupd/LVFS.
> #### About board-specific hacks and workarounds
> 
> It would be undesirable to _add_ again specific patterns for a given board. Here the Raspberry Pi.
> 
> Like alluded to previously, we should aim to support "standard" methods to manage those bits. So no, we shouldn't _add_ any at this point in time. The aim should be to, at some point, drop this, but it's not planned for the near future.
> 

Completely agree although it seems hard to draw a line of what should be in `nixpkgs` and what should go to e.g. `nixos-hardware`. Like we can't drop `raspberrypifw` as sd-image builder depends on it. Reading the discourse post, I see where this goes and this also sounds to good to me (so not as hard after all!). 

It is pretty weird that our multiplatform/generic images are at the same time RPi specific. I wouldn't go as far as removing SD card images and the tooling since it is very useful (and widely used I think) but removing RPi specifics from generic images is a good idea. We can do this in discrete steps 
- move the RPi specifics from generic images into RPi specific files
- move these into nixos-hardware
- drop (move into nixos-hardware) the rest of the RPi specific cruft like `raspberrypifw`, `device-tree_rpi` and RPi kernels
- profit by not having to support (or explain to users why it is bad) all the weird mixtures of unsupported configurations like using mainline kernel with `device-tree_rpi`

> [As hinted previously](https://discourse.nixos.org/t/planning-for-a-better-nixos-on-arm-and-other-non-x86-64-systems/15346) (if you read between the lines) we should aim to support _composing_ the "base" NixOS system on top of external projects (any one of them!) rather than pre-bake device-specific images.
> 
> This holds for all ecosystems, not specific to Raspberry Pi, nor for ARM.

:+1: 

The situation with RPi is quite unfortunate and it shouldn't have a special treatment because of its popularity. The RPi foundation reinvented a lot stuff to make things seemingly more user friendly at the expanse of creating a massive confusion about how the things should be done (were done previously) in a standard manner (dtparams, GPIO, booting..).

> #### About this particular example and the future
> 
> Things are in motion with Tow-Boot to make it well-supported _generally_ with fwupd/LVFS.
> 
> This would include the Raspberry Pi family of devices, in the future.
> 
> So, _one way_ to have this all work will be a future where NixOS has no knowledge of the Raspberry Pi firmware or that it needs to be updated, but instead relies on an external Platform Firmware provider, and then fwupd/LVFS to update the platform firmware, irrespective of the board. (But not limited to a specific one!)

Quite interesting and I certainly support your efforts and can possibly help with some stuff despite the fact I'm not really into UEFI  - I don't have single computer running UEFI at the moment as I don't see any advantage in doing so (no need for secure boot, only reason I found it interesting was that it would allow me running systemd-boot which would allow for bootcounting and automated rollbacks but even that seems possible with just uboot nowadays).

I'll soon get my hands on Pi5 and more Pi4s so I can try UEFI/Tow-Boot!
