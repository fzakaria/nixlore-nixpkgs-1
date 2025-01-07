From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove with lib from meta, trivial cases
Date: Tue, 07 Jan 2025 21:37:50 +0000
Message-ID: <371874.c2576268728@nixpkgs.nixlore.dev>
In-Reply-To: <371874@nixpkgs.nixlore.dev>
References: <371874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371874#issuecomment-2576268728
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NACK.
> 
> You are breaking modules and tests, left and right, some are channel blockers, others aren't. I assume what you do is well-intended, but please pause for a minute.
> 

So I should separate this PR into more PRs, right?

> The entirety of nixpkgs is more complex than something you can simply throw regex search and string replace against. Multiple folks tried this again and again and almost always caused a fallout.
>

> You can't just replace some parts, be it `with lib` or whatever, and then check whether `nil` is able to parse it. That's just one small piece of a puzzle you may or may not see fully yet.


My approach is a little more careful than this. I only use text replacement for well known patterns that are there everywhere. I begin using nil because it's the fastest, I could jump to eval tests directly. BTW the eval tests didn't detect issues that nil detected such as in the changelog field of some packages. As I am separating the big chungus PR into mergeable parts it's much easier to spot weird stuff. I am just automating the low hanging fruits to then bring to mergeable PRs. I don't intend to make the big chungus PR ready to merge ever, it's only a source of a initial diff for the reviewable PRs.

> 
> And while I have you here, please reconsider how you approach both pull-requests as author and as reviewer. Contributing isn't about the numbers. And reviewing is about more than just nitpicks. And you do not need to spam `nixpkgs-review` under every PR. We've had folks do this before and that did not end well.
> 

I setup it to run overnight and queued a few dozen of PRs. Not the best approach but I saw it unblocking a lot of people.

> Also note that there is, to my knowledge, no consensus for removing `with lib` in tiny scopes like `meta`.

I should open a RFC for it. The problem with `with` is that the only way to detect missing stuff is by running a full eval. nil is much faster to detect the silly errors. Suboptimal because of the `__curPos` thing but has potential.
