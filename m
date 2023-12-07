From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sauce-connect: 4.5.4 -> 4.9.1
Date: Thu, 07 Dec 2023 21:57:53 +0000
Message-ID: <272774.c1846172775@nixpkgs.nixlore.dev>
In-Reply-To: <272774@nixpkgs.nixlore.dev>
References: <272774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272774#issuecomment-1846172775
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proof that I ran `nixpkgs-review` successfully as well as proof that the new version runs (`sc --version`):
```
> nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/caleb/.cache/nixpkgs-review/rev-c628cea6f2c022d2107867e0da724af0d2b051c9-1/nixpkgs 12536a0cb51f29a211db96b2d5ac03175e3f6075
Preparing worktree (detached HEAD 12536a0cb51f)
Updating files: 100% (38361/38361), done.
HEAD is now at 12536a0cb51f Merge pull request #272716 from 0xB10C/2023-13-fix-bitcoin-core-darwin-build
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/caleb/.cache/nixpkgs-review/rev-c628cea6f2c022d2107867e0da724af0d2b051c9-1/nixpkgs nixpkgs-overlays=/run/user/1000/tmpjqhd55jy -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff c628cea6f2c022d2107867e0da724af0d2b051c9
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/caleb/.cache/nixpkgs-review/rev-c628cea6f2c022d2107867e0da724af0d2b051c9-1/nixpkgs nixpkgs-overlays=/run/user/1000/tmpjqhd55jy -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
1 package updated:
sauce-connect (4.5.4 → 4.9.1)

$ nix build --nix-path nixpkgs=/home/caleb/.cache/nixpkgs-review/rev-c628cea6f2c022d2107867e0da724af0d2b051c9-1/nixpkgs nixpkgs-overlays=/run/user/1000/tmpjqhd55jy --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/caleb/.cache/nixpkgs-review/rev-c628cea6f2c022d2107867e0da724af0d2b051c9-1/build.nix
1 package built:
sauce-connect

$ /nix/store/frs3bna4fwzacqfi7mi3zbcryx9pgwi4-nix-2.17.1/bin/nix-shell /home/caleb/.cache/nixpkgs-review/rev-c628cea6f2c022d2107867e0da724af0d2b051c9-1/shell.nix --nix-path nixpkgs=/home/caleb/.cache/nixpkgs-review/rev-c628cea6f2c022d2107867e0da724af0d2b051c9-1/nixpkgs nixpkgs-overlays=/run/user/1000/tmpjqhd55jy

[nix-shell:~/.cache/nixpkgs-review/rev-c628cea6f2c022d2107867e0da724af0d2b051c9-1]$ sc --version
Sauce Connect 4.9.1, build 2600 55cc68ff
```
