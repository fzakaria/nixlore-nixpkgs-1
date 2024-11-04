From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: init at 3.1.0
Date: Mon, 04 Nov 2024 19:17:34 +0000
Message-ID: <345810.c2455510743@nixpkgs.nixlore.dev>
In-Reply-To: <345810@nixpkgs.nixlore.dev>
References: <345810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345810#issuecomment-2455510743
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied changes above. Tests pass, basic checks are OK.

 nixpkgs-review pr 345810 log
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/3458
10/head:refs/nixpkgs-review/1
remote: Enumerating objects: 12, done.
remote: Counting objects: 100% (9/9), done.
remote: Compressing objects: 100% (5/5), done.
remote: Total 12 (delta 4), reused 7 (delta 4), pack-reused 3 (from 1)
Unpacking objects: 100% (12/12), 8.52 KiB | 2.84 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   8b832758af57..ec9d16ec651a  master                -> refs/nixpkgs-review/0
 + 3e9323775636...1ca99a8a9ce1 refs/pull/345810/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/spacecadet/.cache/nixpkgs-review/pr-345810-1/nixpkgs ec9d16ec651a969fae9696cadb2d28c4872f9b2d
Preparing worktree (detached HEAD ec9d16ec651a)
Updating files: 100% (44010/44010), done.
HEAD is now at ec9d16ec651a wf-recorder: fix compile for ffmpeg_7 (#353362)
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home
/spacecadet/.cache/nixpkgs-review/pr-345810-1/nixpkgs nixpkgs-overlays=/tmp/tmpacp4bkzy -qaP --xml --out-path --show-trace
 --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 1ca99a8a9ce114ae4d23e576f4f2db4a622fe859
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home
/spacecadet/.cache/nixpkgs-review/pr-345810-1/nixpkgs nixpkgs-overlays=/tmp/tmpacp4bkzy -qaP --xml --out-path --show-trace
 --no-allow-import-from-derivation --meta
1 package added:
snowflake-cli (init at 3.0.0)

$ nix build --file /nix/store/izlcym2d2x85l64ihpavaqaj7dqsilsm-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_
review/nix/review-shell.nix --nix-path nixpkgs=/home/spacecadet/.cache/nixpkgs-review/pr-345810-1/nixpkgs nixpkgs-overlays
=/tmp/tmpacp4bkzy --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-
derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/spacecadet/.cache/n
ixpkgs-review/pr-345810-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmpt3wm0tkz.nix --argstr attrs-path /home/spacecadet/.
cache/nixpkgs-review/pr-345810-1/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/345810

2 packages built:
snowflake-cli snowflake-cli.dist

$ /nix/store/x6b4rr799djkf8a2abwf59fadcbyasc1-nix-2.18.8/bin/nix-shell --argstr system x86_64-linux --argstr nixpkgs-path 
/home/spacecadet/.cache/nixpkgs-review/pr-345810-1/nixpkgs --argstr nixpkgs-config-path /tmp/tmpt3wm0tkz.nix --argstr attr
s-path /home/spacecadet/.cache/nixpkgs-review/pr-345810-1/attrs.nix --nix-path nixpkgs=/home/spacecadet/.cache/nixpkgs-rev
iew/pr-345810-1/nixpkgs nixpkgs-overlays=/tmp/tmpacp4bkzy /nix/store/izlcym2d2x85l64ihpavaqaj7dqsilsm-nixpkgs-review-2.10.
4/lib/python3.11/site-packages/nixpkgs_review/nix/review-shell.nix
this path will be fetched (1.09 MiB download, 6.89 MiB unpacked):
  /nix/store/j5n790vpyjnqc9kz31s9k8limg5jbk37-bash-interactive-5.2p37
copying path '/nix/store/j5n790vpyjnqc9kz31s9k8limg5jbk37-bash-interactive-5.2p37' from 'https://cache.nixos.org'...
```
