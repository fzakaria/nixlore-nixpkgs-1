From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Sun, 19 Jan 2025 11:52:17 +0000
Message-ID: <368739.c2600826532@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2600826532
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess for future non-space-related questions it is better to start a new issue relevant to it or in some cases a Discourse thread and mention me there.

I haven't yet much understood on what discourse is about yet, but will use discourse for non-space related questions from now on.

> `btrfs filesystem df` is more useful for space use than `df`, and 2GiB free is compatible with BtrFS running out of space… I am afraid that grow-balance-shrink for such cases might be the most efficient approach if you want to run BtrFS close to capacity.

I actually didn't think `2Gb` would be prone for issues as well..
Well i did grow-balance-shrink as well now but doing that everytime feels quite tedious.
Its not that i lack space, i mean i do, but the need to keep free space in the `btrfs` partition feels just wasteful
and even if i do keep enough free space, it wont fix any issue since i would end in the same situation due to me forgetting to `nix-collect-garbage` or `nix-store --optimise`
Does this also happen for ext4?
and why does this happen only for `/nix` and not for `/home`?
I am pretty sure i had same free space left in `/nix` and `/home` before but i could balance `/home` but i couldn't balance `/nix`

well
i ran `btrfs filesystem df /nix` just now and it shows this,
```
Data, single: total=14.84GiB, used=13.52GiB
System, DUP: total=32.00MiB, used=16.00KiB
Metadata, DUP: total=768.00MiB, used=610.02MiB
GlobalReserve, single: total=32.23MiB, used=0.00B
```

My 
`sudo lvdisplay /dev/nixos/lv_nixos_nix`
shows
```
  --- Logical volume ---
  LV Path                /dev/nixos/lv_nixos_nix
  LV Name                lv_nixos_nix
  VG Name                nixos
  LV UUID                OuZ2xO-MELu-anf8-rT3r-xzsU-alz6-ja6FlK
  LV Write Access        read/write
  LV Creation host, time NixOS, 2025-01-12 14:59:21 +0530
  LV Status              available
  # open                 1
  LV Size                19.00 GiB
  Current LE             4864
  Segments               2
  Allocation             inherit
  Read ahead sectors     auto
  - currently set to     256
  Block device           254:0
```

Any issue in my current config?
