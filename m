From: "arathunku" <arathunku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terramate: 0.9.0 -> 0.10.0
Date: Mon, 05 Aug 2024 14:03:23 +0000
Message-ID: <332169.c2269159491@nixpkgs.nixlore.dev>
In-Reply-To: <332169@nixpkgs.nixlore.dev>
References: <332169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332169#issuecomment-2269159491
X-GitHub-Login: arathunku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran:
```sh
$ nix-shell -p nixpkgs-review --run "nixpkgs-review rev --no-shell HEAD"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/arathunku/.cache/nixpkgs-review/rev-ee3d036102388342fb0bee12ff395c96f8e1a7db/nixpkgs e43dc12efa8fa47dc4efb1e52f579c321dfd7e66
Preparing worktree (detached HEAD e43dc12efa8f)
Updating files: 100% (42679/42679), done.
HEAD is now at e43dc12efa8f python312Packages.pagelabels: 1.2.0 -> 1.2.1
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/arathunku/.cache/nixpkgs-review/rev-ee3d036102388342fb0bee12ff395c96f8e1a7db/nixpkgs nixpkgs-overlays=/run/user/1000/tmp8j_6ojm4 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff ee3d036102388342fb0bee12ff395c96f8e1a7db
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/arathunku/.cache/nixpkgs-review/rev-ee3d036102388342fb0bee12ff395c96f8e1a7db/nixpkgs nixpkgs-overlays=/run/user/1000/tmp8j_6ojm4 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
1 package updated:
terramate (0.9.0 → 0.10.0)

$ nix build --file /nix/store/c5ym3hahib1jj9da18niib26a1ly68f7-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/arathunku/.cache/nixpkgs-review/rev-ee3d036102388342fb0bee12ff395c96f8e1a7db/nixpkgs nixpkgs-overlays=/run/user/1000/tmp8j_6ojm4' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/arathunku/.cache/nixpkgs-review/rev-ee3d036102388342fb0bee12ff395c96f8e1a7db/nixpkgs --argstr nixpkgs-config-path /run/user/1000/tmpm_4ioshg.nix --argstr attrs-path /home/arathunku/.cache/nixpkgs-review/rev-ee3d036102388342fb0bee12ff395c96f8e1a7db/attrs.nix
1 package built:
terramate

$ git worktree remove -f /home/arathunku/.cache/nixpkgs-review/rev-ee3d036102388342fb0bee12ff395c96f8e1a7db/nixpkgs
took 4m30s ~/code/nixpkgs on  terramate-v0.10.0:master [$]
```
Without any errors, local built on Linux x86 also passed(`nix build .#terramate`). I force pushed commit to retrigger CI because it looks like it might be a flaky test error? If it happens again on another built I'll try to investigate closer but I cannot repro the error locally.
