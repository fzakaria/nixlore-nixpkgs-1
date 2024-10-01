From: "momeemt" <momeemt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: 1.1.0 -> 1.1.2
Date: Tue, 01 Oct 2024 04:24:03 +0000
Message-ID: <344532.c2384757919@nixpkgs.nixlore.dev>
In-Reply-To: <344532@nixpkgs.nixlore.dev>
References: <344532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344532#issuecomment-2384757919
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build this package again, but nix shows the following error. Is my local environment causing this?

```
❯ nixpkgs-review pr 344532                                                                                                                                                                    [332/1932]
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/344532/head:refs/nixpkgs-review/1
remote: Enumerating objects: 5042, done.
remote: Counting objects: 100% (3607/3607), done.
remote: Compressing objects: 100% (1135/1135), done.
remote: Total 5042 (delta 2902), reused 2909 (delta 2397), pack-reused 1435 (from 1)
Receiving objects: 100% (5042/5042), 3.55 MiB | 8.64 MiB/s, done.
Resolving deltas: 100% (2985/2985), completed with 870 local objects.
From https://github.com/NixOS/nixpkgs
   6710d0dd013f..b2dd9cd1e1b7  master                -> refs/nixpkgs-review/0
 + bb89119ec78a...1c9f2c6f473f refs/pull/344532/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /Users/momeemt/.cache/nixpkgs-review/pr-344532-1/nixpkgs b2dd9cd1e1b7cafb7d380ed9357e005ae1773f6c
Preparing worktree (detached HEAD b2dd9cd1e1b7)
Updating files: 100% (43493/43493), done.
HEAD is now at b2dd9cd1e1b7 mpv: fix build on darwin (#345600)
$ git merge --no-commit --no-ff 1c9f2c6f473f637518e521c9de7c9abf39e1a03f
Automatic merge went well; stopped before committing as requested
$ nix build --file /nix/store/dz06k69xdrhw0cgm7a9irmg27sva0v79-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/Users/momeemt/.cache/nixpkgs-review/pr-3445
32-1/nixpkgs nixpkgs-overlays=/var/folders/09/9ttjqns51hx4cl_3c96llt_r0000gp/T/tmp3hlbp1er' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --arg
str system aarch64-darwin --argstr nixpkgs-path /Users/momeemt/.cache/nixpkgs-review/pr-344532-1/nixpkgs --argstr nixpkgs-config-path /var/folders/09/9ttjqns51hx4cl_3c96llt_r0000gp/T/tmprtf_5hv7.nix --argstr attrs-
path /Users/momeemt/.cache/nixpkgs-review/pr-344532-1/attrs.nix
error: builder for '/nix/store/wai9gb2y8cazmzd6gx3pl70rbvkpl3ys-lowdown-1.1.2.drv' failed with exit code 1;
       last 10 log lines:
       > install -m 0444 liblowdown.so.1 /nix/store/rky9sfqpkcim4qrqwm4vb8paii9ddyyn-lowdown-1.1.2-lib/lib
       > ( cd /nix/store/rky9sfqpkcim4qrqwm4vb8paii9ddyyn-lowdown-1.1.2-lib/lib && ln -sf liblowdown.so.1 liblowdown.so )
       > Running phase: fixupPhase
       > Moving /nix/store/rky9sfqpkcim4qrqwm4vb8paii9ddyyn-lowdown-1.1.2-lib/lib/pkgconfig to /nix/store/v6y2xlz0vck20bcglaxv3s6zzykfjp68-lowdown-1.1.2-dev/lib/pkgconfig
       > Patching '/nix/store/v6y2xlz0vck20bcglaxv3s6zzykfjp68-lowdown-1.1.2-dev/lib/pkgconfig/lowdown.pc' includedir to output /nix/store/v6y2xlz0vck20bcglaxv3s6zzykfjp68-lowdown-1.1.2-dev
       > checking for references to /private/tmp/nix-build-lowdown-1.1.2.drv-0/ in /nix/store/hx19ngh6z3ds3wxrnr6x92ynx4a3blr9-lowdown-1.1.2...
       > patching script interpreter paths in /nix/store/hx19ngh6z3ds3wxrnr6x92ynx4a3blr9-lowdown-1.1.2
       > stripping (with command strip and flags -S) in  /nix/store/hx19ngh6z3ds3wxrnr6x92ynx4a3blr9-lowdown-1.1.2/bin
       > /nix/store/rky9sfqpkcim4qrqwm4vb8paii9ddyyn-lowdown-1.1.2-lib/lib/liblowdown.1.dylib: fixing dylib
       > error: install_name_tool: changing install names or rpaths can't be redone for: /nix/store/rky9sfqpkcim4qrqwm4vb8paii9ddyyn-lowdown-1.1.2-lib/lib/liblowdown.1.dylib (for architecture arm64) because larger
updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
       For full logs, run 'nix-store -l /nix/store/wai9gb2y8cazmzd6gx3pl70rbvkpl3ys-lowdown-1.1.2.drv'.
```
