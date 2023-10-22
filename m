From: "KodyVB" <KodyVB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Czkawka missing .desktop file for GUI
Date: Sun, 22 Oct 2023 16:45:46 +0000
Message-ID: <262665.c1774141085@nixpkgs.nixlore.dev>
In-Reply-To: <262665@nixpkgs.nixlore.dev>
References: <262665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262665#issuecomment-1774141085
X-GitHub-Login: KodyVB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the following:
1. Fork the nixpkgs repo
2. Ran `git clone --depth 1 https://github.com/KodyVB/nixpkgs.git`
3. `cd`'d into the directory and ran `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 262720"`

It failed with the following:
```console
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/262720/head:refs/nixpkgs-review/1
remote: Enumerating objects: 4055995, done.
remote: Counting objects: 100% (4055993/4055993), done.
remote: Compressing objects: 100% (969219/969219), done.
remote: Total 4027123 (delta 2795929), reused 4011728 (delta 2781707), pack-reused 0
Receiving objects: 100% (4027123/4027123), 3.22 GiB | 11.32 MiB/s, done.
Resolving deltas: 100% (2795929/2795929), completed with 7199 local objects.
From https://github.com/NixOS/nixpkgs
 * [new branch]              master                -> refs/nixpkgs-review/0
 * [new ref]                 refs/pull/262720/head -> refs/nixpkgs-review/1
$ git worktree add /home/kody/.cache/nixpkgs-review/pr-262720/nixpkgs 132ce512b7e8f601afec616517eb02f6a84841c2
Preparing worktree (detached HEAD 132ce512b7e)
Updating files: 100% (37749/37749), done.
HEAD is now at 132ce512b7e Merge pull request #262471 from kilianar/calibre-6.29.0
$ git merge --no-commit --no-ff c49bdf8449987c4567f115f0a52aa387abd716ee
fatal: refusing to merge unrelated histories
https://github.com/NixOS/nixpkgs/pull/262720 failed to build
```

Sorry if I'm doing anything wrong - I'm very new to NixOS and am not nearly as acquainted with it as something like Arch.
