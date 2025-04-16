From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd: 3.5.16 -> 3.5.19
Date: Wed, 16 Apr 2025 18:36:46 +0000
Message-ID: <390981.c2810406145@nixpkgs.nixlore.dev>
In-Reply-To: <390981@nixpkgs.nixlore.dev>
References: <390981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390981#issuecomment-2810406145
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why ofborg failed. Tests pass for me on aarch64
```
[nix-shell:~/nixpkgs]# nix-shell -p nixpkgs-review --run "nixpkgs-review pr 390981"
No GitHub token provided via GITHUB_TOKEN variable. Falling back to local evaluation.
Tip: Install the `gh` command line tool and run `gh auth login` to authenticate.
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/390981/merge:refs/nixpkgs-review/1
remote: Enumerating objects: 33, done.
remote: Counting objects: 100% (23/23), done.
remote: Compressing objects: 100% (15/15), done.
Unpacking objects: 100% (33/33), 31.26 KiB | 3.13 MiB/s, done.
remote: Total 33 (delta 16), reused 9 (delta 8), pack-reused 10 (from 3)
From https://github.com/NixOS/nixpkgs
   f171cc962d2c..2bf02093864a  master                 -> refs/nixpkgs-review/0
 + ae5156b0ba5b...2d218c1cee08 refs/pull/390981/merge -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /root/.cache/nixpkgs-review/pr-390981-2/nixpkgs 2bf02093864a744c635db9cad5e656ceffc466b8
Preparing worktree (detached HEAD 2bf02093864a)
Updating files: 100% (47329/47329), done.
HEAD is now at 2bf02093864a screen-pipe: Remove remaining darwin.apple_sdk_12_3 use (#399032)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-linux -f <nixpkgs> --nix-path nixpkgs=/root/.cache/nixpkgs-review/pr-390981-2/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1996-0/nix-shell-2084-0/nix-shell-92945-0/tmphu6kdiyf -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git checkout 2d218c1cee08a2f5e84cfdce40845c4f82c757a6
Previous HEAD position was 2bf02093864a screen-pipe: Remove remaining darwin.apple_sdk_12_3 use (#399032)
HEAD is now at 2d218c1cee08 Merge 8c3af1b67166056d33dece63f595fc947b7c82a4 into 2bf02093864a744c635db9cad5e656ceffc466b8
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-linux -f <nixpkgs> --nix-path nixpkgs=/root/.cache/nixpkgs-review/pr-390981-2/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1996-0/nix-shell-2084-0/nix-shell-92945-0/tmphu6kdiyf -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'aarch64-linux' ---------
1 package updated:
etcd (3.5.16 → 3.5.19)


$ nix build --file /nix/store/s9qdqylsaaywjjvf2fmz8nwrdmwj3sw2-nixpkgs-review-3.0.1/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/root/.cache/nixpkgs-review/pr-390981-2/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1996-0/nix-shell-2084-0/nix-shell-92945-0/tmphu6kdiyf' --extra-experimental-features 'nix-command no-url-literals'
--no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system aarch64-linux --argstr nixpkgs-path /root/.cache/nixpkgs-review/pr-390981-2/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-1996-0/nix-shell-2084-0/nix-shell-92945-0/tmpb5rm40l6.nix --argstr attrs-path /root/.cache/nixpkgs-review/pr-390981-2/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/390981

--------- Report for 'aarch64-linux' ---------
1 package built:
etcd


$ /nix/store/jncfa28x5pc0qjff1x0q76b7vn7labf4-nix-2.24.14/bin/nix-shell --argstr local-system aarch64-linux --argstr nixpkgs-path /root/.cache/nixpkgs-review/pr-390981-2/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-1996-0/nix-shell-2084-0/nix-shell-92945-0/tmpb5rm40l6.nix --argstr attrs-path /root/.cache/nixpkgs-review/pr-390981-2/attrs.nix --nix-path 'nixpkgs=/root/.cache/nixpkgs-review/pr-390981-2/nixpkgs nixpkgs-overlays=/tmp/nix-shell-1996-0/nix-shell-2084-0/nix-shell-92945-0/tmphu6kdiyf' /nix/store/s9qdqylsaaywjjvf2fmz8nwrdmwj3sw2-nixpkgs-review-3.0.1/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-390981-2]# nix-build ./nixpkgs -A nixosTests.etcd
/nix/store/5gb4d2jdg69msh3j375z8hcs45zc374d-vm-test-run-etcd

[nix-shell:~/.cache/nixpkgs-review/pr-390981-2]# nix-build ./nixpkgs -A nixosTests.etcd-cluster
/nix/store/ni4pz268165b11lafmq9mnhpcgzysp1d-vm-test-run-etcd-cluster
```
