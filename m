From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update cursor to 0.44.11, add multi-platform support, modify update sh
Date: Mon, 06 Jan 2025 03:40:30 +0000
Message-ID: <371260.c2572217814@nixpkgs.nixlore.dev>
In-Reply-To: <371260@nixpkgs.nixlore.dev>
References: <371260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371260#issuecomment-2572217814
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I want to merge those with a squash, so I ran `git rebase -i HEAD~3` and I got many overwhelming things to look at

Let's imagine you've pressed "sync fork" on Github. Now your `master` branch is up to date with `nixpkgs:master` and your branch is still behind it.

Next, use `git rebase master` to shift your branch to start at the top of `nixpkgs:master`. If anyone made a change in nixpkgs that affects your branch, git will try to merge those automatically (or give you notes in your files showing the before/after changes. In that case, edit your files to bring them up to date then run `git rebase --continue`)

Note that the CONTRIBUTING.md file says `git fetch upstream master`. This does the same thing as the `sync fork` button. 

OK, so about the screen you saw:
1. `git rebase -i` triggers an interactive rebase. Git opens an editor with a list of changes. Each change has a keyword in front: "pick" means "commit", "skip" means "don't commit", and "squash" means "merge into the commit below".
2. `So "git squash" means is the same as "git rebase -i" plus changing the first keyword to "squash" -- it combines the two commits into one.
3. "git rebase -i HEAD~3" means "I want to back up three commits and rebase (add the recent commits from another branch, usually master, before that point)"

You only need `rebase -i` if you need to squash commits or re-order them. Let's say you want to add your name to `maintainers/maintainer-list.nix`. (I recommend you do this, it gives you some extra powers around PRs). So you make the change and commit it, and now you have:
```
Add aspauldingcode to maintainers
update cursor to 0.44.11, add multi-platform-support...
```
You may want to flip the order of these -- maintainers first, then cursor updates, as you're changing the cursor code more often. So you run `git rebase -i HEAD~3` and see:
```
pick 12345 Add aspauldingcode to maintainers
pick 67890 update cursor to 0.44.11, add multi-platform-support
pick ABCDE ...something else...
```

If you switch the first two lines and save the file, you'll switch the order of the commits:
```
pick 67890 update cursor to 0.44.11, add multi-platform-support
pick 12345 Add aspauldingcode to maintainers
pick ABCDE ...something else...
```

Now any squashes happen to the top of the list.

Remember to `git push --force-with-lease` when you`re done to publish the update.

## Fixing the mixed up merge

Send me the output of `git status` please and we'll figure it out
