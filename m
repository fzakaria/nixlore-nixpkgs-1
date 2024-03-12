From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic-client: init at unstable-2024-02-08
Date: Tue, 12 Mar 2024 14:42:48 +0000
Message-ID: <274481.c1991815015@nixpkgs.nixlore.dev>
In-Reply-To: <274481@nixpkgs.nixlore.dev>
References: <274481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274481#issuecomment-1991815015
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently this
```nix
lockFile = "${src}/Cargo.lock";
```
was causing an IFD to occur (probably the lockfile is parsed by nix at eval time?) and both `nixpkgs-rev` and the CI were failing. Now I copied the lockfile to the PR's branch and did this
```nix
lockFile = ./Cargo.lock;
```
The nixpkgs manual suggests it (and I found many other packages doing the same).

I also tried adding `passthru.updateScript = nix-update-script { };` and manually running it but probably it expects that the upstream GitHub repository has releases or tags, so since it failed I haven't added it.
```
~/projects/aciceri/nixpkgs:attic? λ nix run n#nixpkgs-review -- pr 274481
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/274481/head:refs/nixpkgs-review/1
$ git worktree add /home/ccr/.cache/nixpkgs-review/pr-274481-3/nixpkgs 3f86dedcc507143018a900cee727dc64e15df30d
Preparing worktree (detached HEAD 3f86dedcc507)
Updating files: 100% (40430/40430), done.
HEAD is now at 3f86dedcc507 Merge pull request #295182 from r-ryantm/auto-update/earthly
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/ccr/.cache/nixpkgs-review/pr-274481-3/nixpkgs nixpkgs-overlays=/tmp/tmpfpsdvutc -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 71fac07422fdfe21aa6567680e9e0cfdf13790d2
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/ccr/.cache/nixpkgs-review/pr-274481-3/nixpkgs nixpkgs-overlays=/tmp/tmpfpsdvutc -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
1 package added:
attic (init at 2024-2-8)

$ nix build --nix-path nixpkgs=/home/ccr/.cache/nixpkgs-review/pr-274481-3/nixpkgs nixpkgs-overlays=/tmp/tmpfpsdvutc --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/ccr/.cache/nixpkgs-review/pr-274481-3/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/274481

1 package built:
attic

$ /nix/store/6r0bm8shswm9v08kzvq24ib48mx3kxmn-nix-2.18.1/bin/nix-shell /home/ccr/.cache/nixpkgs-review/pr-274481-3/shell.nix --nix-path nixpkgs=/home/ccr/.cache/nixpkgs-review/pr-274481-3/nixpkgs nixpkgs-overlays=/tmp/tmpfpsdvutc
```
