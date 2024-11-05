From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: init at 3.1.0
Date: Tue, 05 Nov 2024 05:23:32 +0000
Message-ID: <345810.c2456261760@nixpkgs.nixlore.dev>
In-Reply-To: <345810@nixpkgs.nixlore.dev>
References: <345810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345810#issuecomment-2456261760
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of changes:

* **Bumped version to 3.1.0**. I think it would make little sense to merge this PR and then open a new one to bump the version. The only material difference is adding `pytest-factoryboy` to `nativeCheckInputs`. If changes like this are not allowed in a PR in review, please let me know, I will roll this back.
* Shell completion generation apparently had a race in it. One or more of completions would occasionally not generate, instead containing an error like
```
   An unexpected exception occurred. Use --debug option to see the traceback. Exception message:
   [Errno 17] File exists: '/build/tmp.W654FVhCPT/.config/snowflake/logs'
```
I added a fake config that disables logging, and now the completions are reliably generated.

Alternative approach would had been to generate a HOME for every shell, but that seemed more awkward.

nixpkgs-review pr 345810
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/3458
10/head:refs/nixpkgs-review/1
remote: Enumerating objects: 986, done.
remote: Counting objects: 100% (700/700), done.
remote: Compressing objects: 100% (177/177), done.
remote: Total 986 (delta 594), reused 586 (delta 522), pack-reused 286 (from 1)
Receiving objects: 100% (986/986), 1.36 MiB | 18.56 MiB/s, done.
Resolving deltas: 100% (652/652), completed with 263 local objects.
From https://github.com/NixOS/nixpkgs
   ec9d16ec651a..aa689c679c90  master                -> refs/nixpkgs-review/0
 + 1ca99a8a9ce1...483eb12ac9a3 refs/pull/345810/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/spacecadet/.cache/nixpkgs-review/pr-345810-2/nixpkgs aa689c679c90ea9a84c99cfb1ef5a7ab4ddbbf9b
Preparing worktree (detached HEAD aa689c679c90)
Updating files: 100% (44025/44025), done.
HEAD is now at aa689c679c90 dialect: 2.4.2 -> 2.5.0 (#353294)
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home
/spacecadet/.cache/nixpkgs-review/pr-345810-2/nixpkgs nixpkgs-overlays=/tmp/tmp3mu80mp_ -qaP --xml --out-path --show-trace
 --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 483eb12ac9a3b137c730c927a7a1929e152cc6fc
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home
/spacecadet/.cache/nixpkgs-review/pr-345810-2/nixpkgs nixpkgs-overlays=/tmp/tmp3mu80mp_ -qaP --xml --out-path --show-trace
 --no-allow-import-from-derivation --meta
1 package added:
snowflake-cli (init at 3.1.0)

$ nix build --file /nix/store/izlcym2d2x85l64ihpavaqaj7dqsilsm-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_
review/nix/review-shell.nix --nix-path nixpkgs=/home/spacecadet/.cache/nixpkgs-review/pr-345810-2/nixpkgs nixpkgs-overlays
=/tmp/tmp3mu80mp_ --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-
derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/spacecadet/.cache/n
ixpkgs-review/pr-345810-2/nixpkgs --argstr nixpkgs-config-path /tmp/tmpdd8voo08.nix --argstr attrs-path /home/spacecadet/.
cache/nixpkgs-review/pr-345810-2/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/345810

2 packages built:
snowflake-cli snowflake-cli.dist

$ /nix/store/x6b4rr799djkf8a2abwf59fadcbyasc1-nix-2.18.8/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path 
/home/spacecadet/.cache/nixpkgs-review/pr-345810-2/nixpkgs --argstr nixpkgs-config-path /tmp/tmpdd8voo08.nix --argstr attr
s-path /home/spacecadet/.cache/nixpkgs-review/pr-345810-2/attrs.nix --nix-path nixpkgs=/home/spacecadet/.cache/nixpkgs-rev
iew/pr-345810-2/nixpkgs nixpkgs-overlays=/tmp/tmp3mu80mp_ /nix/store/izlcym2d2x85l64ihpavaqaj7dqsilsm-nixpkgs-review-2.10.
4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix

```
