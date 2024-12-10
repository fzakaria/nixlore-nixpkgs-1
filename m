From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce script to automatically resolve conflicts after treewide changes (such as reformats)
Date: Tue, 10 Dec 2024 00:07:21 +0000
Message-ID: <363759.rc1876952316@nixpkgs.nixlore.dev>
In-Reply-To: <363759@nixpkgs.nixlore.dev>
References: <363759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363759#discussion_r1876952316
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/format-rebase/run.sh b/maintainers/scripts/format-rebase/run.sh
> @@ -0,0 +1,63 @@
> [...]
> +    # FIXME: Problem, example with PR 363407 (60b1ab8ae23e1b15f8054e8fe4d8775bdfe26bc5)
> +    # (After resolving an irrelevant conflict), the merge with strategy theirs causes a syntax error
> +    # We need to not merge any files, but always take the entire file from the other side
> +    # Kind of something with reset or checkout maybe?
> +    #
> +    # Probably a filter-branch should work, by effectively ignoring the formatting commit, and just reapplying the formatting on all files.
> +    # The formatting commit should only be used to speed this up. In particular there might be intermediate commits that need to be formatted that haven't been formatted at all before (in that exact state)
> +    # After the filter branch, a rebase should work without problems

Here's how to reproduce the problem (assuming you're in a Nixpkgs checkout)
```
git fetch git@github.com:tweag/nixpkgs.git
git checkout file_picker
git worktree add ../format-rebase format-rebase
../format-rebase/maintainers/scripts/format-rebase/run.sh treewide-pinned
```

```
Executing: /home/tweagysil/src/nixpkgs/format-rebase/maintainers/scripts/format-rebase/format-head.sh /tmp/tmp.xhoR8v9FKd/reformatted-files
Formatting pkgs/by-name/fl/fluffychat/package.nix
pkgs/by-name/fl/fluffychat/package.nix:12:3:
   |
12 |   targetFlutterPlatform ? "linux",
   |   ^
unexpected 't'
expecting expression

warning: execution failed: /home/tweagysil/src/nixpkgs/format-rebase/maintainers/scripts/format-rebase/format-head.sh /tmp/tmp.xhoR8v9FKd/reformatted-files
```
