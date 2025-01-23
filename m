From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Treewide Nix reformat pass 1 [skip treewide]
Date: Thu, 23 Jan 2025 13:59:04 +0000
Message-ID: <322537.c2609880629@nixpkgs.nixlore.dev>
In-Reply-To: <322537@nixpkgs.nixlore.dev>
References: <322537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322537#issuecomment-2609880629
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git filter-branch` is too slooooow for casual small rebases.

A much simpler way to do merges and rebase after this PR is to use my `nixfmt-mergetool` script for `nixfmt` at https://github.com/NixOS/nixfmt/pull/277

To quote from there:

```
usage: nixfmt-mergetool LOCAL BASE REMOTE MERGED

A `git-mergetool`-compatible merge tool that uses `nixfmt` to merge more
stuff.

This tool rejects all non-`.nix` files, for `.nix` files it simply

- calls `nixfmt` on its first three inputs, followed by
- running `git merge-file` on the same inputs, followed by
- running `nixfmt` on the result.

Put the following to your `~/.gitconfig`:

[mergetool "nixfmt"]
    cmd = nixfmt-mergetool "$LOCAL" "$BASE" "$REMOTE" "$MERGED"
    trustExitCode = true

Then, when `git merge` or `git rebase` fails, run

git mergetool -t nixfmt .
# or, only for some specific files
git mergetool -t nixfmt FILE1 FILE2 FILE3

and some `.nix` files will probably get merged automagically.

Note that files that `git` merges successfully even before `git mergetool`
will be ignored by `git mergetool`.

If you don't like the result, run

git restore --merge .
# or, only for some specific files
git restore --merge FILE1 FILE2 FILE3

to return back to the unmerged state.
```
