From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] release-lib: build packages without `meta.platforms` on all platforms
Date: Tue, 29 Oct 2024 18:07:15 +0000
Message-ID: <351919.c2444998605@nixpkgs.nixlore.dev>
In-Reply-To: <351919@nixpkgs.nixlore.dev>
References: <351919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351919#issuecomment-2444998605
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it’s complicated. It’s ~23k permanent *new* Hydra jobs, but those jobs largely consist of packages that are already getting built because of other jobs. For instance, we have no job for `gnome-common.aarch64-linux`, because it has no `meta.platforms` set, which seems absurd, but of course it’s getting built on other platforms anyway because other things that are already in the jobset bring it in as a dependency.

I would estimate that the total number of things that will actually be built that weren’t before would be in the hundreds – it should basically mostly be leaf packages without `meta.platforms` set. Nothing should be *rebuilt* from this change – it doesn’t throw anything out, just pile more on. Actually reasonably estimating the number of builds is going to require a little work to query the cache, and I’m not sure how to avoid counting failing builds there.

That said, `master` may be problematic as the merge into `staging-next` would cause a duplication of all the work relating to the new jobs, but I think that, if this is fine to merge at all, `staging-next` would seem reasonable, as it is not going to cause any existing builds to be thrown out. I will tentatively retarget to `staging-next`, but I am waiting to hear from people with more Hydra‐fu than me as to the correct approach here.
