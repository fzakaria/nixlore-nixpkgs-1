From: "selfuryon" <selfuryon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: update nim1 v1.6.14 -> v1.6.18 and nim2 v2.0.0 -> v2.0.2
Date: Fri, 22 Dec 2023 23:55:16 +0000
Message-ID: <276161.c1868138302@nixpkgs.nixlore.dev>
In-Reply-To: <276161@nixpkgs.nixlore.dev>
References: <276161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276161#issuecomment-1868138302
X-GitHub-Login: selfuryon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, now I fixed `fruzzy`. Currently, nixpkgs unstable use `nim` as a reference to `nim2`, so I just switched to `nim1` for building this package.

The output of `nix run nixpkgs#nixpkgs-review -- pr 276161` now.

The output
```console
$ nix run nixpkgs#nixpkgs-review -- pr 276161
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/276161/head:refs/nixpkgs-review/1
remote: Enumerating objects: 36, done.
remote: Counting objects: 100% (31/31), done.
remote: Compressing objects: 100% (18/18), done.
remote: Total 36 (delta 23), reused 16 (delta 13), pack-reused 5
Unpacking objects: 100% (36/36), 192.93 KiB | 671.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   f23b7cac2866..22ea4c79f1b3  master                -> refs/nixpkgs-review/0
 + 8efc18da1b30...1623bdca4f17 refs/pull/276161/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/syakovlev/.cache/nixpkgs-review/pr-276161-1/nixpkgs 22ea4c79f1b3858fb1bff1b39f2c59ebe7a20877
Preparing worktree (detached HEAD 22ea4c79f1b3)
Updating files: 100% (38655/38655), done.
HEAD is now at 22ea4c79f1b3 Merge pull request #275944 from r-ryantm/auto-update/python310Packages.pyorthanc
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/syakovlev/.cache/nixpkgs-review/pr-276161-1/nixpkgs nixpkgs-overlays=/tmp/tmpgwl2e7b5 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 1623bdca4f17ca8753d234e2499d7476284cd419
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/syakovlev/.cache/nixpkgs-review/pr-276161-1/nixpkgs nixpkgs-overlays=/tmp/tmpgwl2e7b5 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
27 packages updated:
atlas-unstable base45 c2nim emocli eris hottext mosdepth nim-unwrapped-1 (1.6.14 → 1.6.18) nim-unwrapped-2 (2.0.0 → 2.0.2) nimble nimdow nimlsp nimmm nim_builder (2.0.0 → 2.0.2) nim_lk nitch nitter-unstable nrpl promexplorer snekim swaycwd syndicate_utils tridactyl-native ttop vimplugin-fruzzy nim1 (1.6.14 → 1.6.18) nim (2.0.0 → 2.0.2)

$ nix build --nix-path nixpkgs=/home/syakovlev/.cache/nixpkgs-review/pr-276161-1/nixpkgs nixpkgs-overlays=/tmp/tmpgwl2e7b5 --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/syakovlev/.cache/nixpkgs-review/pr-276161-1/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/276161

28 packages built:
base45 c2nim emocli eriscmd eriscmd.bin hottext mosdepth nim nim-atlas nim-unwrapped-1 nim-unwrapped-2 nim1 nim_builder nim_lk nimble nimdow nimlsp nimmm nitch nitter nrpl promexplorer snekim swaycwd syndicate_utils tridactyl-native ttop vimPlugins.fruzzy

$ /nix/store/p1l4j192w1abk7mmkg60qmvc18svhky4-nix-2.18.1/bin/nix-shell /home/syakovlev/.cache/nixpkgs-review/pr-276161-1/shell.nix --nix-path nixpkgs=/home/syakovlev/.cache/nixpkgs-review/pr-276161-1/nixpkgs nixpkgs-overlays=/tmp/tmpgwl2e7b5
```
Looks like everything is fine.
