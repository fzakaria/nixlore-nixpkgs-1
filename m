From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Clarify commit separation convention
Date: Wed, 23 Apr 2025 20:39:34 +0000
Message-ID: <400934.rc2056841784@nixpkgs.nixlore.dev>
In-Reply-To: <400934.rc2055743783@nixpkgs.nixlore.dev>
References: <400934@nixpkgs.nixlore.dev> <400934.rc2055743783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400934#discussion_r2056841784
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -491,19 +491,27 @@ To get a sense for what changes are considered mass rebuilds, see [previously me
> [...]
> -- For consistency, there should not be a period at the end of the commit message's summary line (the first line of the commit message).
> +  For example:
> +  - If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use `git rebase -i`.
> +    See [Squashing Commits](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History#_squashing) for additional information.
> +
> +> [!Note]
> +> Reviewers should _not_ ask commit authors to make changes to the commit history unless it _clearly_ violates a written guideline.
> +> Notably there is a wide range of acceptable options for the commit history, ranging from many small independent commits to larger commits that are still independent and understandable by themselves.

> > This note as-is will probably lead to fewer comments along the lines of "please split things up" from non-committer reviewers. This is actively bad,
> 
> You are saying that reviewers have no time, but them complaining about reviewers being told to spend less time telling contributors to resquash their commits?

No. I am concerned about fewer "please split" comments, **not** about fewer "please squash" comments.

Yes, we have not enough reviewers. And we have even fewer committers!

What's my goal as a non-committer-reviewer? To help the contributor bring the PR into a shape that is so easy and quick to understand, that a committer can merge it with ease. As such, comments about commit structure should be OK in general. If we have a shared goal of making the job for the **next** person to look at the PR easier, then this shouldn't be a problem.

The problem in https://github.com/NixOS/nixpkgs/pull/398764 was **not**, that "commit structure" was discussed. The problem was a lack of guidelines to which reviewers can point, thus leading to conflicting messages - **that** was what lead to the frustration.

Right now, we have no clear guidelines, so some reviewers says "please split" and some say "please squash".

With the proposal as currently written, we will have fewer of **both** - which is not really helping the case. Instead of focusing on what reviewers are allowed to comment on or not, we should focus on what the PR should look like in the end. If there's a clear picture of that, we will not have conflicting messages and thus no problem.

---

> Having reviewers spend their time on making sure that a simple rearrangement never shares a commit with a version bump is not something we can afford at present, and is an unpleasant experience to be on the receiving end of.

"cleanup" + "version bump" are just entirely unrelated. In fact the **only** thing they have in common is the point of time they happen at. But "doing things at the same time" is what a *Pull Request* of multiple commits is for. A *commit* is never the right "unit" to do "multiple things together". If we make this a clear rule, then it's easy to follow and discussions are not needed, eventually.

Again, this is about increasing the chances of getting something committed. I'm sure a contributor will understand **consistent** feedback about this, with the reasoning to make the job of a committer easier and thus leading to a faster merge. If the experience to be on the receiving end of that is an unpleasant experience, then the communication fell apart somewhere else, i.e. in the "how" this was communicated.

TBH, commit discipline is terrible on the bigger scale of nixpkgs. There's so much information that could go into commit messages, that just never makes it in there. But if we don't start splitting commits up properly, we don't even have the right place to put this information. By splitting things up, you **have** to come up with a commit title at least, which often already gives you *some* information. But it also gives you a base to write better commit messages, especially when you suddenly need to start thinking about that commit as a unit more. Compare that to the commit with version bump *and* cleanup together - chances are much lower that somebody is going to write a proper commit message for that.
