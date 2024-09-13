From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: deprecate latestCompatibleLinuxPackages
Date: Fri, 13 Sep 2024 15:36:02 +0000
Message-ID: <341596.c2349240432@nixpkgs.nixlore.dev>
In-Reply-To: <341596@nixpkgs.nixlore.dev>
References: <341596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341596#issuecomment-2349240432
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Keeping those releases until ZFS catches up would likely be a better outcome for most people.

Feel free to try again to convince the kernel team, but my understanding is this is a non-starter. That's the kernel team's prerogative. 

> If you need a "more recent than LTS, but still ZFS compatible" kernel, this is the best option we have

I'd argue that explicitly setting the kernel version is a better option. It avoids hidden downgrades and ensures that users are aware of the impact of changing the kernel. For most users they shouldn't need to touch the kernel version at all, as zfs tends to have good support for the longterm kernels. For everybody else, I'm of the opinion that they should explicitly opt in to specific kernel versions

> We probably do need better documentation for it though.

I'm not convinced that any amount of documentation will fix the fundamental problem that this option will silently downgrade kernels, exposing unaware users to potential breakage. This is a bad behavior that we on the zfs maintenance team (amarshall and I) would rather not support.

Personally I only run zfs 2.2 and on the stable/longterm kernel.
