From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sun, 12 Jan 2025 12:54:13 +0000
Message-ID: <368739.c2585723089@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2585723089
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

YES!! YES!!!
I SOMEWHAT DID IT!!
Before i continue,

> Re: LVM2 — and even if you knew, it's not a guarantee that it would seem suitable for how you viewed your needs when installing, or that it is suitable for your current needs! Migrating existing setup onto LVM2 might be complicated. You might want to look up LUKS (partition encryption) to make an informed decision about the setup if you end up doing tedious migrations anyway.

I know Its a complicated setup and such, but after realising about `LVM` and you using it,
i just couldn't control myself knowing on how many times i have resized my partition till now..
But as you said i did research on `LVM` (not on `LUKS` however because i don't keep encryption even in my current drive cos its too complicated)

> Why ext4 for `/home/`: I like boring stuff for `/home/`. I have used BtrFS since the days where I _did_ lose `/nix` to BtrFS bugs once a couple of years (it got much better since then), so boring means ext4 to me.
> 
> Why BtrFS for `/nix`: some debugging sessions create symlinks by tens of thousands per try; on ext4 I ran out of inodes a couple of time and decided that BtrFS is fine for this specific application.
> 
> Why `mkfs` of `/tmp` on boot: I like a few very custom workflows that slowly accumulate garbage in `/tmp`, and not all of it gets cleaned up quickly. Reformatting is faster than removing file by file. Reformatting as BtrFS is much faster than Ext4.

I see Makes sense.

> About non-recursive-bind-mount: the good news is that if you understand everything before, you'll have a working system with a larger `/nix` before that step. This step is just to clean up old `/nix` contents from `/` without booting from installation CD. Booting from the installation CD just for the cleanup is a fine alternative, of course. I say contents because in any case you still need an empty `/nix` on `/` for mounting the real `/nix` partition there.

I am (i think?) at this part and i don't know whether i am supposed to do it or not?
I am very genuinely confused right now..
So lemme explain what i basically did

- I had a root partition of arch which i deleted
- Created that as `LVM` partition
- Created a `vg` 
- Created an `lv`
- made it as `btrfs` filesystem
- I mounted the `lv` 
I was confused on how to exactly transfer and bind it so
- I copied everything to the mounted `lv`
- I wrote in the `fstab` (and realised its showing warning as `read-only` even tho i opened in `sudo`)
- I then instead wrote in `hardware-configuration.nix`
Now here is the funniest part for me
- I changed the `nix` in `/` to `nixs` so after `nix-rebuild` it will mount the `/mnt/nix to /nix`
- I found out none of the commands work
- I panic and try to `shutdown` but the command doesn't work
I start dying from laughter at my stupidity but the best part is i felt like a god when i was still able to go back in previous generation and it was working.. (pretty cool tbh but no terminal commands work)
- i realised i need to fix it again (and fix it by using `ubuntu live`)
- found some mistake where i found out i need to use `rsync --archive --hard-links --acls --one-file-system --verbose /nix/{store,var} /mnt/nix` to copy everything 
- I did `nixos-rebuild` switch (without renaming `/nix`) and `Nixos` works where `nix` folder disappeared but still takes up space.. 
- I went back previous generation when `lv_nix` hasn't been mounted yet and renamed `/nix` to `/nixt`
- I come back to latest generation and `nixos` works with no issue..

Now my question is..
About non-recursive-bind-mount..
I don't get it now
As in What exactly i have to do now
or am i even supposed to do that with the way i did now
or whether i followed the instruction you stated before...
(This is what i understood from what you explained on how to move my /nix to new partition and i added my mix of knowledge on lvm that i acquired recently, Sorry if this was not what you intended)

Cant i just remove the `/nixt` folder now by `rm -rf /nixt?`

> Nice thing about Nix is that updating Nix-managed things ends up in a global-system state pretty close to a reinstall (some parts of $HOME might have a different story, but `/home`-preserving reinstalls have the same limitations).

Yep!
