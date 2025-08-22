From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs-merge-bot needs to market itself somehow
Date: Fri, 22 Aug 2025 19:42:47 +0000
Message-ID: <378214.c3215429195@nixpkgs.nixlore.dev>
In-Reply-To: <378214@nixpkgs.nixlore.dev>
References: <378214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378214#issuecomment-3215429195
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's two thoughts on how to do this, solving two different usecases brought up in this issue.

## PR is approved but folks don't know they could use the merge bot

On approved PRs after some time period has passed (2 days? 1 week?) `@NixOS/nixpkgs-merge-bot` will comment with "I see this PR has been approved but not merged. Do you want me to merge this? &lt;GitHub ids&gt;, you can comment `@NixOS/nixpkgs-merge-bot` and I'll do so." We'd subtract out from that list of IDs anyone who is part of `@NixOS/nixpkgs-committers` so as to remove spam (and also, they're going to just be able to hit the merge button). If the list is empty, no comment would occur.

Implementing this message would rely on some scheduled task that goes through PRs on a regular (daily? twice-daily?) cadence and sees whether they meet the criteria, then does the relevant action. It would resemble the labeling work that @wolfgangwalther implemented.

## Merge bot is used but the rules don't allow merge

On unsuccessful attempts to use the merge bot (by folks who the rules say should not be able to merge, say, or because it's not approved), `@NixOS/nixpkgs-merge-bot` will comment with "I can't merge this PR because &lt;reason&gt;. See the &lt;rules&gt;. Once this PR is able to be merged by me, &lt;GitHub ids&gt;, you can comment `@NixOS/nixpkgs-merge-bot` and I'll do so."

This would be implemented in the part of the merge bot that listens to notifications. I'm not familiar enough with that (is it a webhook?) to say, but it would live next to the merge code.

<hr/>

The goal here would be to not put spam on every review, but to nudge folks to take action if it appears that things are blocked because of (a) ignorance or (b) trigger-happiness.
