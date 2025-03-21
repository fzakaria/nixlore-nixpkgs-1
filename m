From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-of-theseus: init at 0-unstable-2023-02-13
Date: Fri, 21 Mar 2025 05:59:14 +0000
Message-ID: <391587.c2742394537@nixpkgs.nixlore.dev>
In-Reply-To: <391587@nixpkgs.nixlore.dev>
References: <391587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391587#issuecomment-2742394537
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You will want to fix-up & reword the commits here via `git rebase`. Interactively you can:

```console
$ git rebase -i HEAD~2
```

Will open the `$EDITOR`. Change

```
pick 5294d98663 git-of-theseus: init at 961bda0
pick 84bc34afd6 Update package.nix
```

to

```
reword 5294d98663 git-of-theseus: init at 961bda0
fixup  84bc34afd6 Update package.nix
```

Reset the commit message title to reflect the _new_ version @ `0-unstable-2023-02-13` instead of the hash.

```console
$ git rebase --continue
```

to fixup the initial commit with the new versions.

Then remove the `with lib;` & `rec` (if possible). Use `git add -p` to interactively check over your changes then `git commit --amend` to amend the original commit. When you are ready to go `git push --force-with-lease origin git-of-theseus`.

Since these are just fixups based on a review, they should not pollute the Git history.
