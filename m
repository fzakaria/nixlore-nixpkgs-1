From: "unhitched9271" <unhitched9271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rename `openzfs_unstable` to `openzfs_staging`
Date: Mon, 04 Nov 2024 12:43:40 +0000
Message-ID: <342339.c2454621223@nixpkgs.nixlore.dev>
In-Reply-To: <342339@nixpkgs.nixlore.dev>
References: <342339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342339#issuecomment-2454621223
X-GitHub-Login: unhitched9271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> > Personally, I think it’s a bit crazy to run a pre-release version of a filesystem just to use a newer Kernel version, but that’s me, and everyone has different trade-offs for their use-cases.)
>
> The use case here is usually something like
>
> 1. My <hardware> is essentially unusable on <current kernel>
> 2. My <hardware> isn't unusable on <latest kernel>
> 3. The comparative disadvantage is worthwhile to have usable <hardware>
>
> For instance, the only reason I'm on unstable zfs is because the alternative is constant kernel panics from my graphics card... There really isn't an alternative

This is also the case for me. I had 6.10 pinned as it had support for my hardware, and had an accompanying stable version of zfs. To standardize my configuration, the rest of my hosts had the same pairing.

However given the speed of the removal of 6.10 kernel from NixOS, I essentially overnight couldn't _easily_ update software anymore, or build new hosts. I tried and failed understand how to create an overlay solely for the kernel and zfs, the motivation for one was so I could hang onto 6.10 until there was a new stable version of zfs available for the 6.11 kernel.

Therefore moving to 6.11 and the unstable version of zfs was the only _achievable_ option for me in the short term.

This was my first experience of using new hardware which needed a newer kernel on NixOS, and having the ability to use the currently installed kernel being yanked overnight wasn't pleasant.
I appreciate the kernel is EOL... but wouldn't a warning be a more reasonable way of **preventing** this scenario from  occuring?

I also appreciate ZFS likely isn't the most popular FS on NixOS - but surely warnings instead of force (and if not) a well  documented workaround should be readily available so that people at least have the choice --->

Upgrade to current kernel + unstable zfs

**OR**

stay on the EOL kernel + stable zfs, _until a new stable release of zfs is available._
