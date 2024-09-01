From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ieda: init at 0-unstable-2024-10-11
Date: Sun, 01 Sep 2024 10:33:52 +0000
Message-ID: <338769.c2323277237@nixpkgs.nixlore.dev>
In-Reply-To: <338769@nixpkgs.nixlore.dev>
References: <338769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338769#issuecomment-2323277237
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of nixpkgs review
```bash
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/xin/.cache/nixpkgs-review/rev-946c72a0127a04c905bde0e799a6bebedfe4625b/nixpkgs a2c345850e5e1d96c62e7fa8ca6c9d77ebad1c37
Preparing worktree (detached HEAD a2c345850e5e)
Updating files: 100% (43003/43003), done.
HEAD is now at a2c345850e5e brogue-ce: 1.14 -> 1.14.1
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/xin/.cache/nixpkgs-review/rev-946c72a0127a04c905bde0e799a6bebedfe4625b/nixpkgs nixpkgs-overlays=/tmp/nix-shell.IxnOaA/tmpi7fkpvm2 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 946c72a0127a04c905bde0e799a6bebedfe4625b
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/xin/.cache/nixpkgs-review/rev-946c72a0127a04c905bde0e799a6bebedfe4625b/nixpkgs nixpkgs-overlays=/tmp/nix-shell.IxnOaA/tmpi7fkpvm2 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
1 package added:
ieda (init at 2024-08-14)

warning: ignoring the client-specified setting 'system', because it is a restricted setting and you are not a trusted user
$ nix build --file /nix/store/s5dnqifxhlqrd8zicabxswwdgjlhplvq-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/xin/.cache/nixpkgs-review/rev-946c72a0127a04c905bde0e799a6bebedfe4625b/nixpkgs nixpkgs-overlays=/tmp/nix-shell.IxnOaA/tmpi7fkpvm2' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/xin/.cache/nixpkgs-review/rev-946c72a0127a04c905bde0e799a6bebedfe4625b/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell.IxnOaA/tmpy4tv6tkg.nix --argstr attrs-path /home/xin/.cache/nixpkgs-review/rev-946c72a0127a04c905bde0e799a6bebedfe4625b/attrs.nix
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
[1/10/12 built, 166 copied (4014.8/4015.4 MiB), 723.1 MiB DL] building iEDA-2024-08-14 (buildPhase): [701/1148] Building CXX object src/operation/iRT/source/toolkit/monitor/CMakeFiles/irt1 package built:
ieda

$ /nix/store/hvkjjva2knprwmqaa989wrxhlw3zc19v-nix-2.18.5/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path /home/xin/.cache/nixpkgs-review/rev-946c72a0127a04c905bde0e799a6bebedfe4625b/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell.IxnOaA/tmpy4tv6tkg.nix --argstr attrs-path /home/xin/.cache/nixpkgs-review/rev-946c72a0127a04c905bde0e799a6bebedfe4625b/attrs.nix --nix-path 'nixpkgs=/home/xin/.cache/nixpkgs-review/rev-946c72a0127a04c905bde0e799a6bebedfe4625b/nixpkgs nixpkgs-overlays=/tmp/nix-shell.IxnOaA/tmpi7fkpvm2' /nix/store/s5dnqifxhlqrd8zicabxswwdgjlhplvq-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix
this path will be fetched (1.09 MiB download, 6.89 MiB unpacked):
  /nix/store/17avbnwwl5r1r9x7fjridjfafdbgmhjd-bash-interactive-5.2p32
copying path '/nix/store/17avbnwwl5r1r9x7fjridjfafdbgmhjd-bash-interactive-5.2p32' from 'https://mirrors.cernet.edu.cn/nix-channels/store'...
```
