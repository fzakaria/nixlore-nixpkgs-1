From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.elevenlabs: init at 1.2.2
Date: Tue, 21 May 2024 09:46:29 +0000
Message-ID: <313087.c2122220882@nixpkgs.nixlore.dev>
In-Reply-To: <313087@nixpkgs.nixlore.dev>
References: <313087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313087#issuecomment-2122220882
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the current change:
```console
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 725, done.
remote: Counting objects: 100% (668/668), done.
remote: Compressing objects: 100% (319/319), done.
remote: Total 725 (delta 432), reused 492 (delta 316), pack-reused 57
Receiving objects: 100% (725/725), 948.10 KiB | 3.56 MiB/s, done.
Resolving deltas: 100% (437/437), completed with 73 local objects.
From https://github.com/NixOS/nixpkgs
   ad86d10f138d..2999c9360467  master     -> refs/nixpkgs-review/0
$ git worktree add /Users/ivan/.cache/nixpkgs-review/rev-6d6b8927782349eee5cdb047eb194f92a0da1c01/nixpkgs 2999c9360467c46604a9f4f1cf0a2fd46c62c9c2
Preparing worktree (detached HEAD 2999c9360467)
Updating files: 100% (41134/41134), done.
HEAD is now at 2999c9360467 Merge pull request #313265 from r-ryantm/auto-update/screenly-cli
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/ivan/.cache/nixpkgs-review/rev-6d6b8927782349eee5cdb047eb194f92a0da1c01/nixpkgs nixpkgs-overlays=/tmp/tmpy9xhitl4 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 6d6b8927782349eee5cdb047eb194f92a0da1c01
Auto-merging pkgs/top-level/python-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/ivan/.cache/nixpkgs-review/rev-6d6b8927782349eee5cdb047eb194f92a0da1c01/nixpkgs nixpkgs-overlays=/tmp/tmpy9xhitl4 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
2 packages added:
python311Packages.elevenlabs (init at 1.2.2) python312Packages.elevenlabs (init at 1.2.2)

$ nix build --nix-path nixpkgs=/Users/ivan/.cache/nixpkgs-review/rev-6d6b8927782349eee5cdb047eb194f92a0da1c01/nixpkgs nixpkgs-overlays=/tmp/tmpy9xhitl4 --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation -f /Users/ivan/.cache/nixpkgs-review/rev-6d6b8927782349eee5cdb047eb194f92a0da1c01/build.nix
4 packages built:
python311Packages.elevenlabs python311Packages.elevenlabs.dist python312Packages.elevenlabs python312Packages.elevenlabs.dist

$ /nix/store/wmim35b9qchk098r3hqd7lyfi621z27i-nix-2.18.1/bin/nix-shell /Users/ivan/.cache/nixpkgs-review/rev-6d6b8927782349eee5cdb047eb194f92a0da1c01/shell.nix --nix-path nixpkgs=/Users/ivan/.cache/nixpkgs-review/rev-6d6b8927782349eee5cdb047eb194f92a0da1c01/nixpkgs nixpkgs-overlays=/tmp/tmpy9xhitl4

[nix-shell:~/.cache/nixpkgs-review/rev-6d6b8927782349eee5cdb047eb194f92a0da1c01]$ 
```
