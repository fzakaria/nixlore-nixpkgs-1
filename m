From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to mount partitions with "label=partitionlabel" because it is wrongly using by-label instead of by-partlabel
Date: Sun, 03 Dec 2023 11:09:55 +0000
Message-ID: <271731.c1837446367@nixpkgs.nixlore.dev>
In-Reply-To: <271731@nixpkgs.nixlore.dev>
References: <271731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271731#issuecomment-1837446367
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am aware that `by-label` is a property of GPT whereas `by-partlabel` lives in the filesystem. The NixOS manual itself suggests "root-partition" as an example "label".

Sorry but I'm sure you've mixed up these terms. It's the labels which live in the filesystem, not partlabels which are tied to partitions.

> Let's just take Gparted as the lead here, I trust they have thought this through much more deeply than either of us :)
> 
> `by-label` is what corresponds to `Name` in Gparted, and `by-partlabel` corresponds to `Label` in Gparted. NixOS is flouting this convention which leads to users making assumptions and getting into trouble.

I would like to suggest you to make an experiment. When a partition is "unformatted" or "cleared", you can't set `Label` in Gparted (e.g. "Label file system" menu option is grayed out). However, you can set partition name, which would be visible in `/dev/disk/by-partlabel` but not in `/dev/disk/by-label`. It can be checked by via `lsblk --output name,label,partlabel`.

> Perhaps `fileSystems.label` should be renamed `fileSystems.gptlabel` and `partlabel` should become `fileSystems.fslabel` to prevent any future confusion.

I strongly object this change as it would use different convention than in `/dev/disk/by-*`, `blkid`, `lsblk` etc, which would definitely be confusing.
