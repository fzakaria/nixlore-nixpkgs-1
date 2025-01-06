From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_9: 9.15.2 -> 9.15.3
Date: Mon, 06 Jan 2025 00:43:56 +0000
Message-ID: <371303.c2571823638@nixpkgs.nixlore.dev>
In-Reply-To: <371303@nixpkgs.nixlore.dev>
References: <371303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371303#issuecomment-2571823638
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It reports no rebuilds, I'll investigate tomorrow

log
```console
$ nixpkgs-review pr 371303
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/371303/head:refs/nixpkgs-review/1
remote: Enumerating objects: 22487, done.
remote: Counting objects: 100% (8517/8517), done.
remote: Compressing objects: 100% (550/550), done.
remote: Total 22487 (delta 8346), reused 7974 (delta 7967), pack-reused 13970 (from 4)
Receiving objects: 100% (22487/22487), 9.85 MiB | 924.00 KiB/s, done.
Resolving deltas: 100% (11005/11005), completed with 3377 local objects.
From https://github.com/NixOS/nixpkgs
   47d83df727e6..5a58822a1843  master                -> refs/nixpkgs-review/0
   75679255a870..7a4d9674143b  refs/pull/371303/head -> refs/nixpkgs-review/1
$ git worktree add /home/gep/.cache/nixpkgs-review/pr-371303/nixpkgs 5a58822a184375fbca4df768705fd5349916a5f5
Preparing worktree (detached HEAD 5a58822a1843)
Updating files: 100% (45417/45417), done.
HEAD is now at 5a58822a1843 python312Packages.mandown: 1.10.0 -> 1.10.1 (#370595)
$ git merge --no-commit --no-ff 7a4d9674143b2135cbb9091c4a5a46b0d2450110
Automatic merge went well; stopped before committing as requested
Nothing to be built.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/371303
```
Edit: tried it again with the latest `nixpkgs-review` and seems like the script can't download the eval from github: `urllib.error.HTTPError: HTTP Error 403: Forbidden`. I'm not sure why it doesn't eval locally, especially on an older version.
