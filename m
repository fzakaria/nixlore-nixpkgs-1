From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion with amjoseph
Date: Mon, 22 Jan 2024 16:06:06 +0000
Message-ID: <282862.c1904322698@nixpkgs.nixlore.dev>
In-Reply-To: <282862@nixpkgs.nixlore.dev>
References: <282862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282862#issuecomment-1904322698
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, and thanks to all of the previous commenters.

You're right I have self-merged a PR touching a very sensitive part of Nixpkgs, and you're right I merged code of fairly inferior quality (the fact we could remove most of it in the next commits speaks to support that). That was a compromise and I knew it. When you posted the notice in the original PR I took it as you saying it was a bad compromise, which is a fair opinion. I'll own my mistakes if we establish I made a poor choice. To the best of my knowledge, no damage had been done to the builds, evaluation, or any automation at that point. I think we had the time to have a conversation about how to restructure (or write from scratch) things properly, without anyone ever having to stop consuming e.g. certain python packages in nixpkgs that I sought to unbreak. Your input in this conversation clearly would've been of great value. I'm sure your libcxx PR is. If you had waited with the "relocation" changes a few hours longer I (or someone else from @NixOS/cuda-maintainers) would've very likely spotted the eval errors that later leaked into Samuel's nixpkgs-upkeep and into the CI bumping the channels. I consider that rash and slightly damaging. The damage can be e.g. measured in CI hours, or in hours of people waiting for the channel. All three of the self-merged PRs (counting mine) may have also damaged our trust model, which is what we're now trying to compensate for.

> commit access

Nixpkgs' security model and merge-bots aside, my personal opinion is that the commit access today should only be suspended when there's a reason to expect (more) destructive activity. To me the "relocation" PR seemed like a one off thing, so I don't think the suspension was called for
