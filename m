From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ceph PyO3 tracking issue
Date: Wed, 01 Oct 2025 05:43:44 +0000
Message-ID: <380823.c3354839388@nixpkgs.nixlore.dev>
In-Reply-To: <380823@nixpkgs.nixlore.dev>
References: <380823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380823#issuecomment-3354839388
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So.… at this point the upstream PR that got merged is essentially an elaborate workaround until PyO3 implements (and officially exposes) some interfaces on their end, which unfortunately is not quite the case with Python 3.13 yet (where they are exposed but not officially)?

With that in mind we'll probably see that patch in Ceph for quite a while still (at the very least in Tentacle).
Which means that we could theoretically use that patch, and as a backport to Reef/Squid (the latter being what we currently package) was already asked for (from the Debian side of things) there may be some development in that regard upstream anyway meaning we could at least *hope* for it to land in, like, 19.2.4.
The problem is that looking at the [Ceph release timeline](https://docs.ceph.com/en/latest/releases/) we might see the devs recommending an update to Tentacle instead of backporting (reasonable IMHO) which would be a major release which would have to drop this month and be tested this month so we could get it into 25.11.

If I summed that up correctly then our options are:

- backporting the upstream intermediary workaround for PyO3 on Python 3.12 right away
  - Pros: timely fix, allows moving to 3.12 earlier, getting rid of some tech debt, in time for NixOS 25.11
  - Cons: might break; however this would at worst cause modules to outright fail, with no data corruption, as far a I can tell, so it's a revertible change
- waiting for upstream to backport
  - Pros: official, tested
  - Cons: might not hit until after the 25.11 release meaning we'd have to carry the Python 3.11 related issues from #442652 via vendored stuff for another half year which is kind of a footgun
- waiting for Tentacle
  - Pros and Cons as per the backport above
- if we're lucky; upstream at least opens or merges a backport PR sometime this month, and we can shove that into our ceph package
  - Pros: we stick closer to upstream
  - Cons: unlikely, and also waiting for this means we leave the ceph package broken until that happens

@nh2: did I sum that up correctly?
If so the best choice (with a very big IMHO) would be backporting their PR now-ish.
Given that 25.11 isn't so far away I'd be willing to move one of my clusters over to unstable for the time being to give the patch a proper workout, *however* I use neither the *cephadm* nor *dashboard* modules so I probably wouldn't catch much in that regard[^sigh].

[^sigh]: To be honest, with all the PRs to which I reply with "I'm not using that" I start wondering what I *am* actually using 🙃
