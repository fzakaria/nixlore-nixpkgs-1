From: "Rishik-Y" <Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Showing "No space left on device" even though clearly having enough space
Date: Fri, 10 Jan 2025 13:45:13 +0000
Message-ID: <368739.c2582746180@nixpkgs.nixlore.dev>
In-Reply-To: <368739@nixpkgs.nixlore.dev>
References: <368739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368739#issuecomment-2582746180
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Version control for as large a share of the manually created files as possible is very much recommended!
> 
> (Well, backups are recommended too, but they are subject to hardware costs for some kinds of content, while version-controlling all the text you ever type is usually a rounding error)

I see.

> I now wonder if you have enabled filesystem-level deduplication or filesystem-level compression somehow.

I am sure i haven't enable filesystem-level deduplication but can't say for sure about filesystem-level compression tho

> Also, what does `btrfs filesystem df` say now?
```
btrfs filesystem df /
Data, single: total=18.97GiB, used=16.22GiB
System, DUP: total=8.00MiB, used=16.00KiB
Metadata, DUP: total=1.50GiB, used=1.04GiB
GlobalReserve, single: total=71.33MiB, used=0.00B
```

> 
> (But all in all, I cannot exclude that you have ended up with `/nix` on a partition which is too small for comfortable use in a way that you prefer to use it…)

Yeah, i now agree on that, i didn't know it would end up this way, since all the other distro simply required / partition i never thought i should have created a separate partition for `/nix/` 
But i don't think its feasible now to start from scratch to keep another partition for `/nix/` or is there any way to directory do it from OS without reinstalling nixos?

Also,
I just ran `nix-garbage-collect`
and it showed it cleared 10Gb
and it shows this
![image](https://github.com/user-attachments/assets/6e1a6a2a-2bb2-495e-8c8f-ffe4ad60e517)
