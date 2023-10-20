From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-image: remove populateFirmwareCommands in favor of firmwarePartitionContents
Date: Fri, 20 Oct 2023 08:48:39 +0000
Message-ID: <261857.c1772333745@nixpkgs.nixlore.dev>
In-Reply-To: <261857@nixpkgs.nixlore.dev>
References: <261857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261857#issuecomment-1772333745
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is one main reason for this: it's because it is otherwise _really inconvenient_ to add the Platform Firmware for the Raspberry Pi after the fact. Most other platforms, at worse, "just" look at specific offsets on the same storage device, so you can "just" splat the platform firmware there if you don't have better options... But the Raspberry Pi requires a "real" partition. So adding it after the fact requires steps that are way harder to get right.
>

If the partition stays there (even if it's empty, which currently there's no way to disable it) than it is pretty easy to grab firmware (the mechanism provided in this PR makes it less troublesome) and add it to the image manually (mounting it after dding, losetup, guestfish..).

This only affects `aarch64` image which is the only one currently built by Hydra I think and even that one is kind-of semi-official since it is only linked from nixos.wiki. Removal of the RPi specific firmware would make it a bit more inconvenient as you can't just grab an image built by Hydra and dd it to sdcard but you would need to perform additional step if you want to use it on RPi, which would cause some confusion for users used to the current method.

Shouldn't be a blocker but the failure mode is not ideal a la _it was working before why it suddenly doesn't_. So yes, I see why you would want to get rid of the image(s) entirely.

> Now, that doesn't help for "large scale deployment of images", but this is the kind of problem that is not ARM-specific nor Raspberry Pi specific, and require better semantics around producing disk images within NixOS :).

There's another reason which is more important for me (I always build my own images anyway as I have many `armv7l` devices) and that is the ability to fully describe the working image using Nix. I just build the image, dd, put it in the device and call it a day. The specification is fully contained in Nix and doesn't require additional steps nor documentation.

I agree about better semantics and was wondering about that as well - the `sdImage` module is a bit weird since it is not included in NixOS modules by default (I've did that manually yesterday to test the generated documentation and deprecation message, but I've had to comment out `fileSystems` and `boot.postBootCommands` to not break the host).

I think we can use NixOS containers as an inspiration and have a similar mechanism - `sdImage*s*` that would allow configuring bunch of them and have them built on `nixos-rebuild`. Even if they are just a script that would spit out a path to the image (but it also opens up a possibility to have a flasher script and probably much more).

Now the interesting thing is - what about having all the things - `sdImage`, PXE, virtualization, deployment tools (nixops, Nixus, morph) integrated.. I've had this idea couple years ago - describe all your systems within one configuration and specify what backends you want for them. This would allow us to describe a system once and have all these goods available as simple knobs.

I wonder if there were prior efforts in this direction.

---

After further consideration I also don't think removing/moving any of the RPi packages from `nixpkgs` to `nixos-hardware` is a good idea
- there are no guidelines for this
- it would require consensus of all involved parties
- `nixos-hardware` doesn't really have packages (although it has an [overlay for device tree to use dtmerge](https://github.com/NixOS/nixos-hardware/blob/master/raspberry-pi/4/pkgs-overlays.nix#L5) which is perfectly fine and RPi specifics could be provided by that as well)

The device specific SD profiles seem easier to migrate.

I thought I should state this here so it doesn't look like some conspiracy discussed in unrelated PR.

---

Finally related to this PR
- I've tested all the code paths by building x86 SD images (null is handled correctly, fails when the output is not a directory, copies the paths if it is).
- Tested the deprecation message and generated documentation, it looks like this:
```
       - The option definition `sdImage.populateFirmwareCommands' in `/etc/nixos/machines/duck/configuration.nix' no longer has any effect; please remove it.
       Use sdImage.firmwarePartitionContents instead.

       For example, if your sdImage.populateFirmwareCommands were:

         ''
           cp ${pkgs.myBootLoader}/u-boot.bin firmware/
         ''

       You need to conver it to a derivation creating a directory:

         pkgs.runCommand "myFirmware" {} ''
           mkdir $out
           cp ${pkgs.myBootLoader}/u-boot.bin $out/
         ''
```
man:
```
       sdImage.firmwarePartitionContents
           Directory representing /boot/firmware partition on the SD image.

           Type: null or path

           Default: null

           Example:

               pkgs.runCommand "myFirmware" {} ''
                 mkdir $out
                 cp ${pkgs.myBootLoader}/u-boot.bin $out/
               ''

           Declared by:
               <nixpkgs/nixos/modules/sd-image-test.nix>
```
I have not tested on a real device (only with `UbootQemuX86`, since cross compilation is failing on `systemd` and I don't want to get into that right now.

Outstanding questions:
- Do we want a changelog entry as well?
- https://github.com/NixOS/nixpkgs/pull/261857/commits/33f9c8aaffdce5738eaf17403e974a915a81a3e6 changes semantics of couple of options which previously had `undefined` type into `types.lines` that allows merging these (prior to this they would fail if defined multiple times I think). It seems sensible to me to allow merging for them but PTAL
