From: "Dietr1ch" <Dietr1ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vl-convert-python: init at 1.7.0
Date: Wed, 09 Apr 2025 22:31:30 +0000
Message-ID: <397233.c2791124443@nixpkgs.nixlore.dev>
In-Reply-To: <397233@nixpkgs.nixlore.dev>
References: <397233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397233#issuecomment-2791124443
X-GitHub-Login: Dietr1ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds on my x86_64 NixOS workstation,


```fish
nixpkgs-review pr 397233
```

```text
-> Fetching eval results from GitHub actions
-> Successfully fetched rebuilds: no local evaluation needed
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs --depth=1 master:refs/nixpkgs-review/0 pull/397233/merge:refs/nixpkgs-review/1
remote: Enumerating objects: 19, done.
remote: Counting objects: 100% (19/19), done.
remote: Compressing objects: 100% (7/7), done.
remote: Total 7 (delta 6), reused 1 (delta 0), pack-reused 0 (from 0)
Unpacking objects: 100% (7/7), 1.26 KiB | 117.00 KiB/s, done.
$ git worktree add ~/.cache/nixpkgs-review/pr-397233-1/nixpkgs 5634a68563460f36bc2ab878a30e85b6cedd7ccb
Preparing worktree (detached HEAD 5634a6856346)
Updating files: 100% (47193/47193), done.
HEAD is now at 5634a6856346 Merge 04253f30f481530bb020e5a5d61cb86a62b4e443 into 231f9b27731b95f38302451781642b09912ff777
warning: ignoring the client-specified setting 'system', because it is a restricted setting and you are not a trusted user

$ nix build --file /nix/store/j2n1s8xp1wwavaqax1488pmm756xrsl6-nixpkgs-review-3.2.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=~/.cache/nixpkgs-review/pr-397233-1/nixpkgs nixpkgs-overlays=/tmp/tmpr85kvh71' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/diet
r1ch/.cache/nixpkgs-review/pr-397233-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmpejb45z1e.nix --argstr attrs-path ~/.cache/nixpkgs-review/pr-397233-1/attrs.nix
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/397233

--------- Report for 'x86_64-linux' ---------
4 packages built:
python312Packages.vl-convert-python
python312Packages.vl-convert-python.dist
python313Packages.vl-convert-python
python313Packages.vl-convert-python.dist


$ /nix/store/7ak122pm7z76az8kpknd22a21bjxq4qz-nix-2.24.13/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path ~/.cache/nixpkgs-review/pr-397233-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmpejb45z1e.nix --argstr attrs-path ~/.cache/nixpkgs-review/pr-397233-1/attrs.nix --nix-path 'nixpkgs=~/.cache/nixpkgs-review/pr-397233-1/nixpkgs nixpkgs-overlays=/tmp/tmpr85kvh71' /nix/store/j2n1s8xp1wwavaqax1488pmm756xrsl6-nixpkgs-r
eview-3.2.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix
```

As for the package itself working properly, I don't know what to test, I wanted this as a transitive dependency for polars plot library (IIRC it's polars.plot > altair > vega > vl-convert)
