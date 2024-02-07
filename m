From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ir.lv2: use new src
Date: Wed, 07 Feb 2024 16:32:25 +0000
Message-ID: <286798.c1932427814@nixpkgs.nixlore.dev>
In-Reply-To: <286798@nixpkgs.nixlore.dev>
References: <286798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286798#issuecomment-1932427814
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

odd, when I try to test this PR, I get:
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/286798/head:refs/nixpkgs-review/1
remote: Enumerating objects: 1666, done.
remote: Counting objects: 100% (1333/1333), done.
remote: Compressing objects: 100% (442/442), done.
remote: Total 1666 (delta 1051), reused 1067 (delta 856), pack-reused 333
Receiving objects: 100% (1666/1666), 1.88 MiB | 9.42 MiB/s, done.
Resolving deltas: 100% (1106/1106), completed with 284 local objects.
From https://github.com/NixOS/nixpkgs
   0f6a104a33e8..77adc8879ca3  master                -> refs/nixpkgs-review/0
   0ed778e82d49..bc7b0f5e6073  refs/pull/286798/head -> refs/nixpkgs-review/1
Auto packing the repository in background for optimum performance.
See "git help gc" for manual housekeeping.
$ git worktree add /home/bart/.cache/nixpkgs-review/pr-286798/nixpkgs 77adc8879ca39b3869243bd6602b4ab928f62c0f
Preparing worktree (detached HEAD 77adc8879ca3)
Updating files: 100% (39380/39380), done.
HEAD is now at 77adc8879ca3 Merge pull request #286759 from onny/posterazor-mainprogram
$ git merge --no-commit --no-ff bc7b0f5e607308aaf9beea906f2ea98e4d612ced
Automatic merge went well; stopped before committing as requested
Nothing to be built.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/286798

Result of `nixpkgs-review pr 286798` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

$ /run/current-system/sw/bin/nom-shell /home/bart/.cache/nixpkgs-review/pr-286798/shell.nix --nix-path nixpkgs=/home/bart/.cache/nixpkgs-review/pr-286798/nixpkgs nixpkgs-overlays=/tmp/tmpyecru85x

```

Why would it say ``Nothing to be built``?
