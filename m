From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor -> add platforms
Date: Mon, 13 Jan 2025 18:33:58 +0000
Message-ID: <373494.c2587907791@nixpkgs.nixlore.dev>
In-Reply-To: <373494@nixpkgs.nixlore.dev>
References: <373494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373494#issuecomment-2587907791
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just tried to `git commit --amend` a previous commit so I could nixfmt the cursor `package.nix` and pass a formatting test there.

Once you push a commit, you can't append to it. So what you do is use `git rebase -i ~2` to see the pushed commit and your "fix it" commit, mark the top (latest) commit as `fixup` (squash, keep old description), and `git push --force-with-lease`.

If you look at the top of the [PR](https://github.com/NixOS/nixpkgs/pull/373494), you'll see a tab labeled "Commits: 2". If you click on that tab, you'll see both of them listed. So follow the instructions in the previous paragraph to rebase, fixup, and force push so you only have one commit.

P.S. I'm planning to submit a PR today that includes your `sources` list and automatically updates all of the entries. Once it merges, you can rebase on top of it.
