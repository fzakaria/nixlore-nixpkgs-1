From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwritten style guides should be written
Date: Wed, 26 Mar 2025 23:13:04 +0000
Message-ID: <387072.c2755968998@nixpkgs.nixlore.dev>
In-Reply-To: <387072@nixpkgs.nixlore.dev>
References: <387072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-2755968998
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's two things in #386715 that I believe are unacceptable.

The first is using the "request changes" flow to ask for an update the PR title. Maintainers are allowed to edit PR titles; this doesn't need a round trip.

The second is taking multiple rounds to bring up suggestions that were visible in the first diff. If the package needs to be placed in `pkgs/by-name`, why wait until the third (!) round of reviews to bring it up? After a couple round trips, contributors feel like anything they do to appease reviewers will be met with yet another previously-unmentioned objection.

Here's another example, where a reviewer waits until the second round of reviews to suggest replacing a `mkdir`+`cp`+`chmod` with `install`, despite it being visible in the first patchset: https://github.com/NixOS/nixpkgs/pull/393146#discussion_r2015090666

I'll quote the entire section "The Death of a Thousand Round Trips" from Simon Tatham's ["Code Review Antipatterns"](https://www.chiark.greenend.org.uk/~sgtatham/quasiblog/code-review-antipatterns/) article:

> You start reading the code. As soon as you see a nitpick, you add a review comment pointing it out. Then you stop reading.
> 
> The developer conscientiously fixes your nitpick, and submits a revised patch.
> 
> You start reading that version. You spot another nitpick, independent of the first. You _could_ perfectly well have mentioned it the first time, but you didn’t, because you didn’t get that far. So you point that out – and stop reading again.
> 
> And so on. Iterate until the developer loses hope.
> 
> If you’re in a very different time zone from the developer, you get a natural 24-hour round-trip time, so that the patch evolves as slowly as possible. If you’re in a nearby time zone, or the same one, then to delay the patch properly, you’ll have to arrange to be busy with several other things, so you have a good excuse for it taking you a day or two to get round to looking at each new version.
> 
> Resist the temptation to make any remarks like ‘This is looking much better now.’ If you hint that you’re getting closer to being satisfied, you’ll give them reason to keep trying!

It is difficult to describe how discouraging this is. Each round of reviews makes the contributor acutely aware that they're falling for the sunk costs fallacy by continuing to humor the reviewer's completely novel set of one-line changes.

I would also find these reviews less frustrating if they ever expressed gratefulness for the contributor's effort or regret for the hassle of additional review round-trips: a comment like "thank you for making the previous changes, I've spotted a couple more before we can merge" or "I'm sorry but I didn't notice this in the previous round" would go a long way towards keeping contributors from feeling like they're on the wrong side of a ChatGPT transcript.
