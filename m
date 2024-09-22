From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Sun, 22 Sep 2024 17:55:09 +0000
Message-ID: <341596.c2366894799@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#issuecomment-2366894799
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ZFS maintainer still need to specify compatible version bounds because zfs is build for multiple kernel versions. There is no maintenance increase coming from this.

What I meant was the ZFS maintainers manually needing to keep track of which kernel is the latest that is still supported by ZFS which would be the alternative to the flawed and fragile automatic selection mechanism.

> Latest lts doesn't has bcachefs support, which is important for installers.

This does not answer the question of how this changes anything about the problem of the kernel version very likely ending up at LTS at one point or another anyways. Wouldn't your installer just suddenly break because bcachefs would suddenly stop working in such a case?

ZFS+bcachefs support in the same installer just simply cannot be supported in a safe and sustainable manner at this time. That and bcachefs being new and experimental enough warrant a separate installer IMHO. (Perhaps even using Kent's tree with the newest fixes as not everything makes it into mainline in a timely manner AFAIA.)

> I also support a research cluster where we often switch to very current zfs revisions to support newer kernels than zfsUnstable to unlock other very new kernel features. The machines itself have backups, so this is not a concern, but snapshots are nice to have anyway.

I don't see how that's relevant to this case as you'd have to pin the kernel version yourself anyways.

(OT but I wouldn't trust any backups made from a potentially broken filesystem implementation. I'd rather look into porting the new shiny features to an LTS kernel rather than porting ZFS to the newest kernel.)
