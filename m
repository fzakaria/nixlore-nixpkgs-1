From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sat, 11 Jan 2025 23:52:48 +0000
Message-ID: <368739.c2585482963@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2585482963
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: LVM2 — and even if you knew, it's not a guarantee that it would seem suitable for how you viewed your needs when installing, or that it is suitable for your current needs! Migrating existing setup onto LVM2 might be complicated. You might want to look up LUKS (partition encryption) to make an informed decision about the setup if you end up doing tedious migrations anyway.

Why ext4 for `/home/`: I like boring stuff for `/home/`. I have used BtrFS since the days where I _did_ lose `/nix` to BtrFS bugs once a couple of years (it got much better since then), so boring means ext4 to me.

Why BtrFS for `/nix`: some debugging sessions create symlinks by tens of thousands per try; on ext4 I ran out of inodes a couple of time and decided that BtrFS is fine for this specific application.

Why `mkfs` of `/tmp` on boot: I like a few very custom workflows that slowly accumulate garbage in `/tmp`, and not all of it gets cleaned up quickly. Reformatting is faster than removing file by file. Reformatting as BtrFS is much faster than Ext4. 

About non-recursive-bind-mount: the good news is that if you understand everything before, you'll have a working system with a larger `/nix` before that step. This step is just to clean up old `/nix` contents from `/` without booting from installation CD. Booting from the installation CD just for the cleanup is a fine alternative, of course. I say contents because in any case you still need an empty `/nix` on `/` for mounting the real `/nix` partition there.

Nice thing about Nix is that updating Nix-managed things ends up in a global-system state pretty close to a reinstall (some parts of $HOME might have a different story, but `/home`-preserving reinstalls have the same limitations).
