From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking Issue] bcachefs in NixOS
Date: Sun, 17 Dec 2023 15:52:53 +0000
Message-ID: <269580.c1859208140@nixpkgs.nixlore.dev>
In-Reply-To: <269580@nixpkgs.nixlore.dev>
References: <269580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269580#issuecomment-1859208140
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We should just reflow the patches?
> 
> From what the log tells me, it's the same issue we usually have with this kernel. Kent's repo is using a commit that has (now) been included in copy nix is using, and we're having a conflict because they're both the same patch. I have absolutely no idea how to fix this in nixpkgs. Furthermore, this is one of the _strongest_ reasons why I wanted to just get us on `linux_testing` ASAP.

It is very simple to solve, if the generic radix tree stuff is 1:1 exactly what we have in the tree now, we only need to exclude it from the bcachefs patchset.
If it's not, we can exclude it and re-add the deltas.

Did you ask Kent to rebase his tree for the newest stable?

Nonetheless, this is a trivial matter and at least one bcachefs maintainers ought to be able to do this. There's no reason to drop the ball just because of trivial conflicts. 

If this quality bar is not attainable, I would rather ask everyone to wait for a stable release of bcachefs rather than rushing everything over testing. We already had breakage, and it's not like a lot of stuff is stabilized, we still don't have automatic repair to mount in the NixOS modules.

This is a **filesystem**, we are not in the development phase of bcachefs anymore, this will be used by people, so please be considerate of this.
