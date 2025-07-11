From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PR-based workflow for periodic merges
Date: Fri, 11 Jul 2025 22:46:23 +0000
Message-ID: <424345.c3064099460@nixpkgs.nixlore.dev>
In-Reply-To: <424345@nixpkgs.nixlore.dev>
References: <424345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424345#issuecomment-3064099460
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a `git merge` sounds reasonable because it’s a waste of committer time to manually do it; it’s not like we’re going to review the difference between what the two procedures would produce.

After thinking about this some more, I actually feel like a PR workflow for merges would make a lot of sense, contrary to what you said in the other issue, and it would also help with this.

When the merge breaks eval, it’s basically like the merge conflict situation, except that we have to deal with it more immediately because now we can’t bump the eval on the jobset or whatever, which is annoying. In effect, the merge breaking CI is a *semantic merge conflict*, and it should rightly fail the task just like a syntactic one. One way to achieve this would be to run all the workflow stuff before pushing the merge. However… the bot could instead open a PR for it that would automatically get merged as soon as the CI passes (or immediately get entered into the merge queue, once we have those).

The other reason this would be good is that it’s not exactly a secret that basically nobody is reviewing those merges at all and that they would be a great place to hide something malicious, especially when large treewides are involved. We do sometimes mess them up and cause problems, too. The reason we don’t use PRs for them is because GitHub has a useless idea of what a merge commit’s diff should be – I think it’s just “the diff against the first parent”. (Jujutsu solves this…)

So here’s a proposal:

1. We have CI trigger on PRs that merge `master` → `staging-next` or `staging-next` → `staging`.
2. It ensures that the parent commits are sensible.
3. It prints a comment showing an actually useful diff that can be reviewed, i.e., only the conflict resolutions. This would require judicious choice of `--diff-merges` to produce. I think `--diff-merges=remerge` is probably the best option (because it’s the one most like what Jujutsu does).

The bot can open a PR whenever it’s time to do the merge. If there’s conflicts or CI fails, it’ll post a link to it on the issue, or honestly we could just have a team that gets pinged or whatever. It’ll force‐push to its own PR every time the timer fires if it has one open that nobody else has pushed to, rather than making a new one.

Then we can force‐push to the bot’s branch (it can just commit the actual conflict markers) and it’ll fall back to a normal merge flow (i.e. no automatic merge), the merge‐PR CI will trigger and add a comment with a useful representation of the conflict resolution, and we can continue having a norm that it’s okay to just self‐merge for now, but with better tooling and more of an off‐ramp for if we ever get enough resources to properly review these things.

I was kind of hoping that the diff‐printing bot would also serve the “showing the conflict” purpose. But unfortunately I don’t know if `--diff-merges=remerge` would just produce an empty diff there, if you commit the conflict markers. Anyway, just some thoughts; let me know what you think. These merges are basically the only thing where we couldn’t just say “open a PR and immediately self‐merge if you have to”, although of course the friction of that is annoying. That’s because in the past the CI would go crazy and add all sorts of labels and pings, and because the diff is useless to review. If we can solve both of those then it’s more palatable to enforce PRs and CI for everything on `staging-next` and `staging`, and I think force‐pushing to the bot’s PRs and hitting merge would be comparable in convenience to the current manual merge workflow.
