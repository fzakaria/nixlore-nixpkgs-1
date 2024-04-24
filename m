From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: 1.21.11-1 -> 7.0.0
Date: Wed, 24 Apr 2024 17:33:03 +0000
Message-ID: <306341.c2075479908@nixpkgs.nixlore.dev>
In-Reply-To: <306341@nixpkgs.nixlore.dev>
References: <306341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306341#issuecomment-2075479908
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you elaborate what you mean by "fixing the test obscured it"? Did you apply the whole diff I send you or only parts of it?

Yes I did, but retesting it now does show that it works as you suggested. Apparently I missed something previously.

> > I also hardcoded the version from our package instead of using their git detection. The deepClone is slow and this allows for completely removing it in favor of a simple fetcher.
> 
> I am heavily against that. We specifically went that route in #300981, and I thought I had your approval on that.

I did approve that and stand by it, but feel a bit differently today. One of the problems with relying on upstream's git revs is that while we get the commit hash we lose the major version. You can see that above in `73c190a+gitea-1.22.0`. This also seems less than ideal to me, but if you feel strongly a hash-only version is better I'll go along. Ideally we'd keep both the version and the hash. 
 
> In `nixos-23.11` we had multiple version bumps that used commit revs instead of release tags. `git describe` would have helped a lot.

Won't this be somewhat mooted by the separate release cycle for LTS? Do you know if upstream will be cutting releases now instead of just backporting to a branch?

> I don't consider `deepClone` being slow all that bad, since it isn't user-facing. But let me look into making it faster, downloading only the bare minimum for an actually helpful `git describe` to work, if that's alright with you.

I'm open to reverting. It adds a minute or so for any rebuild, and felt unnecessary since this solution exists and is cleaner.

The more I've looked at the versioning in upstream, the more I question if we wouldn't be better off just coding all the version info into nixpkgs rather than trying to run it through their Makefile. I've started working on a fixing the update script and it wouldn't be much harder to also fetch the gitea-compatibility version from the repo.

> But how about moving the discussion to a dedicated issue, away from this PR? We don't need to action right now, especially with #303285 in mind.

👍 

> 
> I hope my response doesn't seem too harsh :(

A bit, but it's ok. I understand you probably feel like I'm stepping on your toes and I want to apologize for that. We can figure out any differences I'm sure. :)
