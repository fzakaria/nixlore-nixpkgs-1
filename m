From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR-based workflow for periodic merges
Date: Sat, 12 Jul 2025 10:43:05 +0000
Message-ID: <424345.c3065049224@nixpkgs.nixlore.dev>
In-Reply-To: <424345@nixpkgs.nixlore.dev>
References: <424345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424345#issuecomment-3065049224
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also can't speak for `haskell-updates` here, btw, since I don't have experience with that workflow (but hopefully you do?). I know they branch off `staging` these days but then only merge from `master`.

Yeah, I'm not thinking too much about that at this stage, yet. I guess once we have something that works for staging-next and staging we can see which parts of that work well for haskell-updates, too, and where we might need some extra work (or stay with what we have). I any case, I would consult with @sternenseemann before, because this is all still very confusing for me as well.

> Oh yeah, forgot to reply to this: I worry that this is possible but haven't come up with a concrete example. It's easy to come up with one for the keep-sorted thing. I think if it's possible it's rare and we can certainly punt this problem to merge queues which will solve it for good.

Hm, no merge queues wouldn't solve what I have in mind. They would just break - and then manual editing is required. My idea was to run treefmt (so keep-sorted as well) in auto-fix mode and commit the changes after doing the merge - so that these issues are taken care of automatically.

> BTW another thing that's quite horrible is when a change on `-next` makes a package a mass rebuild and then it gets changed on `master`. So also preventing the automatic merge and flagging it up for manual review when the rebuild count is huge would be great.

Just for my understanding: An example would be adding `hello` to `stdenv` in `staging-next` - and then changing `hello` independently on master, correct?

So we compare the `merge-master-into-staging-next` vs `staging-next`. This should give us the rebuilds this way. Yes, that should work.

> The branches are sufficiently low-traffic that I don't think fast-forwards would be a problem; the bot can just rebase the merge (even if someone else force-pushed to it) if the target moved since. (I think you can convince Git to rebase merge commits sensibly if you ask really nicely. _Jujutsu fixes this!_)

As @MattSturgeon writes above, fast forward is only possibly by rolling our own. But the above "let's rebase in this case" just boils down to GitHub's "rebase merge" button. So we can just default to this for these PRs, too.
