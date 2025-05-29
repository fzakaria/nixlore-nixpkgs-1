From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Thu, 29 May 2025 13:39:24 +0000
Message-ID: <385143.c2919434731@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#issuecomment-2919434731
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm Just to be transparent, this is not the only thing that's pushing me away in practice, and @winterqt actually answered after I had passed the turning point — I've had other PRs where contributing has been less than pleasant (the ongoing RFC, the rustic module, and maybe others I don't remember). I'm mostly of an overall feeling that the merging process has been made much more taxing, be it due to CI or human reviewers who are maybe just so exhausted they don't care about more than saying "no" any longer.

As you mention a PR being reverted it's actually "fun", because my first bad experience since coming back was actually my rustic PR getting reverted. I don't have issues with the revert itself: I do believe the committer who landed it was a bit too eager to land, and would have waited 1-2 weeks before doing so myself. But I do have issues with the way it was done, and the tone of exchanges.

All that to say, this PR is not a turning point for me, just the straw that broke the camel's back! I'll probably go back to only contributing small changes and just merging them myself for a few years, and come back then to see if I'm getting motivation again for bigger changes.

This being said, I do think that comments like "the whole feature is bad" should have come a few months ago when I first opened the PR and repeatedly pinged matrix, and not now that it was basically ready to land. @SuperSandro2000 had voiced that idea, but I was considering it handled by the various warnings. I think this is emblematic of the architectural issue @Ma27 mentioned, and I do believe that my several pings should have been enough considering the current governance.

-----

@Ma27 
> The big question si however, on what scale was this tested? How many different setups were involved? Are the scenarios theoretical or unrealistic?

I have tested it on 3 machines, all on nixos-unstable:
- one recent x86-64 laptop, only for cups inside a nixos container
- one old x86-64 server, for matrix-synapse, that I put in an overlay and outside any container — this is the "worst case scenario" I've tested I'm speaking of
- one aarch64 rpi, for home-assistant outside any container plus cups in a container

Cups inside nixos-container seems pretty wobbly, but I didn't hit any issue related to desyncs, just networking issues and similar.

These three machines have been happily living since I added them to desyncs, not blocking my updates. I haven't set metrics to check how much they were desynced in practice. But for both home-assistant and cups, I set them as desyncs at a time they were not building, and they worked fine as soon as I completed the process of setting up the desync.

IIRC both times there was already a PR up for the fix, but waiting for it would have meant a few more days of alerts and missed security fixes.

> Sorry for being pedantic here, but calling something "hypothetical" is was something I heard too often before seeing it blow up in production a few weeks later.

I totally understand this concern, and actually now would be the best time to land this — we've just released 25.05, which means we'd have a full 6 months of baking this in nixos-unstable before it reaches stable; and we could easily revert it until then, even though reverting after it reaches stable would be harder.

If we have stronger doubts, we could even rename it to autoUpgrade.experimental.desync.*; which would make it clear that it's a particularly experimental feature, even for nixos-unstable.

> Related, personally I don't want to end up in a situation where I don't voice my concerns about patches because I have to be afraid of being deemed responsible for making them quit.

I totally agree, and I'd like to be clear that I'm not threatquitting! I actually will most likely be stepping back regardless of the result here until I find some motivation again.

This being said, I do think there are solutions to the concerns voiced, like the "experimental" in the option name, that would allow to validate whether the concerns are valid or not; and the current answers I've been reading of "we should not do that regardless of any change" are IMO not good community building. (Just in case, I don't read your comment like this, and the questions you asked are definitely good questions!)

And to be fully transparent... the only good concern I've read why we should not do that regardless of any change was actually well-voiced by @roberth in their change of opinion — the risk of package support deteriorating is a real one that we can't really test better. This being said, I do strongly hope that any package maintainer would not desync their own packages, so I do hope we can try desyncs despite that drawback.
