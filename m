From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why do I get GRUB 452 Pointer out of range when upgrading to 23.11?
Date: Thu, 04 Apr 2024 19:41:32 +0000
Message-ID: <293038.c2038073011@nixpkgs.nixlore.dev>
In-Reply-To: <293038@nixpkgs.nixlore.dev>
References: <293038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293038#issuecomment-2038073011
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Howdy, just landed in a somewhat similar boat today. For all it matters I'm running MBR / aka legacy.
> 
> Upgrading to 2.12 [no rc] didn't quite do the trick for me (that lead to either pre boot menu issues or the same problem, can't remember now). However, **downgrading to 2.06 did**.
> 
> So... in terms of managing GRUB2 version it's really as simple as a basic overlay (yes, after reading the module I was thinking it'll not work for whatever reason):
> 
> ```
>   nixpkgs.overlays = [
>     (final: prev: {
>        grub2 = your_desired_package_goes_here;
>     })
>   ];
> ```
> 
> As for getting the `2.06` - I [did an somewhat ugly hack](https://github.com/allgreed/nixos-config/commit/e1b247dc6923702f814a6098a49d0da2ee86eafd#diff-0c96cbb3b4110e12ea05b55f320dc4b31e769e118ba3c6c7828344d988b4bd39R57) as I was just trying to get it done(tm), obviously just picking an earlier channel or whatever would suffice.
> 
> I'm not commenting on the GRUB2 versioning scheme - yes, the newest version older than `2.12` is apparently `2.06`, but they don't go in `0.06` increments, as the previous one is `2.04`.
> 
> edit: @madorian may I suggest putting a link on the first Discourse topic to this issue

Thanks for this. I only want to clarify that if you're fresh off 23.06 landing into 23.11 after a nixos-rebuild and the system isn't booting, using the grub menu to choose 23.06 won't work. So, what worked for me is:
1. Use the 23.11 installation media following https://wiki.nixos.org/wiki/Bootloader#From_an_installation_media to nixos-enter (a chroot of sorts) into the system (and realize there's no internet connection...).
2. Find an old grub version that worked with "ls /nix/store/*grub-2.06" and execute something like "/nix/store/m5qywhgxrv4i7a97i4gp8p8xxfsi6s0h-grub-2.06/bin/grub-install /dev/sda1 --force" to get the system booting again.
3. Apply the overlay to use the old grub 2.06 version as explained above now that the internet connection is working.

I'm guessing step 2 and 3 will be considered bad practice and that there's a proper way to rollback the bootloader/system without an internet connection... But I couldn't figure it out and this worked for me so...
