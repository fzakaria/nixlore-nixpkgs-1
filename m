From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chrony: 4.5 -> 4.6.1; move to by-name
Date: Wed, 09 Oct 2024 19:21:29 +0000
Message-ID: <346858.c2403264117@nixpkgs.nixlore.dev>
In-Reply-To: <346858@nixpkgs.nixlore.dev>
References: <346858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346858#issuecomment-2403264117
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @infinisil, thank you for elaborating on this!

Just so we're on the same page:
The initial issue with the PR was that I committed the move, reformat, update and fixup for darwin in a [single commit](https://github.com/NixOS/nixpkgs/commit/10c31c25be8d8e77c5ffaa2641c10836c136373d).
To me, that seemed OK as I believe to have seen it done this way in the past.
My assumption of "logical unit" is a lot more coarse, think split by package/module/tests/docs.
It is not very defined and probably differs a lot, developer to developer.

My annoyance with the request to split it into multiple (fine-detailed) commits was that I essentially needed to redo the work in it's entirety for - to me - questionable benefits, since I had (incorrectly) assumed that it would be squashed - not rebased - just judging from a quick glance at the nixpkgs commit history.

In my personal experience, reviewing the changes requires to look at the entire diff - if not the whole file/derivation - as skipping a "run the formatter" commit in the review process could yield.. *bad* outcomes.
Hence I was a bit upset at the request, since doing that just for the review of (to me) trivial changes seemed a bit pointless, as the resulting file looks very readable.

@fpletz was actually chiming in to tell me that I don't need to as many individual commits as initially requested, trying to save me work, not squashing down fine-grained commits.

However, after I resigned to the fact that the only way I can get this approved is by redoing all the changes, I followed my interpretation of the initial demands as best as I could, yielding the current state (which took me about an hour).
