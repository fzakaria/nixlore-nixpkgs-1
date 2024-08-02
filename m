From: "Semnodime" <Semnodime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jpexs: 18.4.1 -> 20.1.0
Date: Fri, 02 Aug 2024 16:08:07 +0000
Message-ID: <331554.c2265718635@nixpkgs.nixlore.dev>
In-Reply-To: <331554@nixpkgs.nixlore.dev>
References: <331554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331554#issuecomment-2265718635
X-GitHub-Login: Semnodime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nix run 'nixpkgs#nixpkgs-review' pr 331554` on x86_64-linux apparently failes to succeed due to a hash mismatch (`error: hash mismatch in fixed-output derivation`):
Which reading do you recommend to aquire the skills / knowledge required to further debug and eventually fix this?
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/331554/head:refs/nixpkgs-review/1
remote: Enumerating objects: 2286, done.
remote: Counting objects: 100% (1844/1844), done.
remote: Compressing objects: 100% (713/713), done.
remote: Total 2286 (delta 1406), reused 1414 (delta 1083), pack-reused 442
Receiving objects: 100% (2286/2286), 2.10 MiB | 6.69 MiB/s, done.
Resolving deltas: 100% (1473/1473), completed with 401 local objects.
From https://github.com/NixOS/nixpkgs
 * [new branch]                master                -> refs/nixpkgs-review/0
 * [new ref]                   refs/pull/331554/head -> refs/nixpkgs-review/1
$ git worktree add /home/user/.cache/nixpkgs-review/pr-331554/nixpkgs 8764d898c4f365d98ef77af140b32c6396eb4e02
Preparing worktree (detached HEAD 8764d898c4f3)
Updating files: 100% (42621/42621), done.
HEAD is now at 8764d898c4f3 Merge pull request #330741 from emilazy/push-rlvumrtyxrmk
$ git merge --no-commit --no-ff 51236af4196d1abcc16ac13818f8569625a86409
Automatic merge went well; stopped before committing as requested
warning: ignoring the client-specified setting 'system', because it is a restricted setting and you are not a trusted user
$ nix build --file /nix/store/c5ym3hahib1jj9da18niib26a1ly68f7-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/user/.cache/nixpkgs-review/pr-331554/nixpkgs nixpkgs-overlays=/tmp/tmpq5nyas6g' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/user/.cache/nixpkgs-review/pr-331554/nixpkgs --argstr nixpkgs-config-path /tmp/tmpgdm6u65e.nix --argstr attrs-path /home/user/.cache/nixpkgs-review/pr-331554/attrs.nix
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
error: hash mismatch in fixed-output derivation '/nix/store/zghivikk0mm4scd9lp7mdf400kfyiplp-source.drv':
         specified: sha256-fLG29PsLJkuCMu0kXHWdFg0Lnvw79O1nQKNVqw2PJBA=
            got:    sha256-ytGtylhyNSdKfuPclZRJasOb/cskW65hMd4NM/q+/Ko=
error: 1 dependencies of derivation '/nix/store/j15md9i1axly3a7wvl4va08c65387lmn-jpexs-20.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xpnkv3m7xzghi4p7xz86a2x1yyyl26i3-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/331554

1 package failed to build:
jpexs

error: build log of '/nix/store/j15md9i1axly3a7wvl4va08c65387lmn-jpexs-20.1.0.drv^*' is not available
error: build log of '/nix/store/09a1lbv292xpmjzaj88k0sffbfq5kig5-jpexs-20.1.0' is not available
$ /nix/store/pf3c5fg5jb2mfa3ysmayk4xv2r9wb8iw-nix-2.18.5/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path /home/user/.cache/nixpkgs-review/pr-331554/nixpkgs --argstr nixpkgs-config-path /tmp/tmpgdm6u65e.nix --argstr attrs-path /home/user/.cache/nixpkgs-review/pr-331554/attrs.nix --nix-path 'nixpkgs=/home/user/.cache/nixpkgs-review/pr-331554/nixpkgs nixpkgs-overlays=/tmp/tmpq5nyas6g' /nix/store/c5ym3hahib1jj9da18niib26a1ly68f7-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix
```
