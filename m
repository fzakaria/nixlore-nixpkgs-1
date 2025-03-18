From: "bugQ" <bugQ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS fails to mount partitions with "label=partitionlabel" because it is wrongly using by-label instead of by-partlabel
Date: Tue, 18 Mar 2025 16:31:54 +0000
Message-ID: <271731.c2733932306@nixpkgs.nixlore.dev>
In-Reply-To: <271731@nixpkgs.nixlore.dev>
References: <271731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271731#issuecomment-2733932306
X-GitHub-Login: bugQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I may offer an opinion:

> ... you cannot see how `by-label` and `by-partlabel` are horribly ambiguous? Not to mention that calling `by-label` a label is wrong these days, its called partition **name**, precisely to prevent this ambiguity and confusion.
> 1. `.label` is too ambiguous to someone glancing over it
>    For me it was lucky because it was just my swap partition, but I imagine someone in the future will also assume `.label` refers to `by-partlabel` (which I feel is not a gigantic leap to make), footgun themselves and lose access to their root partition. Then they'll either need to be comfortable in SystemD's emergency shell, or have a LiveUSB at the ready.

It is clear that you experienced confusion, and hopefully it is clear by now that `.label` does not (and should not) refer to `by-partlabel`. It's worth noting that this terminology comes directly from the Linux project, as evidenced by standard tools such as `lsblk` that refer to filesystem labels with `LABEL` and partition labels with `PARTLABEL`, and of course the the `/dev/disk/` folder layout itself. That some tools such as KDE Partition Manager refer to the latter as "partition name" doesn't change that, and in fact may have only added to the confusion. However, if that is indeed the new naming convention "these days", and we collectively decide that "partition name" is less confusing than "partition label", then that is probably a discussion to have on the Linux kernel mailing list.

All that being said, adding `.partlabel` as an option alongside `.label` may indeed make it more clear to NixOS users what the difference is, and now that #296438 is open, I suggest that this issue be closed.
