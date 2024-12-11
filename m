From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Treewide Nix reformat pass 1 [skip treewide]
Date: Wed, 11 Dec 2024 23:12:04 +0000
Message-ID: <322537.c2537390631@nixpkgs.nixlore.dev>
In-Reply-To: <322537@nixpkgs.nixlore.dev>
References: <322537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322537#issuecomment-2537390631
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a standard way to automatically rebase most of them with formatting applied?

Ended up doing the following:

```bash
# 1. Create empty commit:
git commit --allow-empty -m "EMPTY commit: will absorb relevant formatting changes"

# 2. Move the empty commit to queue beginning:
git rebase -i --keep-base
# Move "EMPTY commit: will absorb relevant formatting changes" entry from last line to the first line.

# 3. Get affected formatted files. Pick the commit from `.git-blame-ignore-revs` for the relevant branch. For `staging` it is `667d42c00d566e091e6b9a19b365099315d0e611`
FORMATTED_FILES=$(git diff --name-only 667d42c00d566e091e6b9a19b365099315d0e611^..667d42c00d566e091e6b9a19b365099315d0e611 -- $(git diff --name-only origin/staging...staging) | tr $'\n' ' ')`

# 4. Reformat:
FILTER_BRANCH_SQUELCH_WARNING=1 git filter-branch --tree-filter "nixfmt $FORMATTED_FILES" -- $(git merge-base origin/staging staging)..
   ...
   Rewrite 6fc0a951e9b7a7e3f80628ca0a6c4c9f54fd2dd6 (56/327) (65 seconds passed, remaining 314 predicted)
   ...
   Rewrite c20df82da66da6521f355af508bfedc047cffa64 (326/326) (1183 seconds passed, remaining 0 predicted)
   Ref 'refs/heads/staging' was rewritten

# 5. Rebase past the reformat (as one would normally do the update):
git rebase -i

# Done
```
