From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-pijulius: 8.2-unstable-2024-07-01 -> 8.2-unstable-2024-08-30
Date: Mon, 02 Sep 2024 07:01:11 +0000
Message-ID: <338912.c2323962041@nixpkgs.nixlore.dev>
In-Reply-To: <338912@nixpkgs.nixlore.dev>
References: <338912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338912#issuecomment-2323962041
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build:

```nix
[nix-shell:~/nixpkgs]$ nixpkgs-review pr 338912
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/338912/head:refs/nixpkgs-review/1
remote: Enumerating objects: 46, done.
remote: Counting objects: 100% (42/42), done.
remote: Compressing objects: 100% (24/24), done.
remote: Total 46 (delta 20), reused 31 (delta 16), pack-reused 4 (from 1)
Unpacking objects: 100% (46/46), 26.90 KiB | 121.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
 * [new branch]                master                -> refs/nixpkgs-review/0
 * [new ref]                   refs/pull/338912/head -> refs/nixpkgs-review/1
$ git worktree add /home/user/.cache/nixpkgs-review/pr-338912/nixpkgs 2ade30b7af0edc22cc56ea3196b4ab27fa03fb1d
Preparing worktree (detached HEAD 2ade30b7af0e)
Updating files: 100% (43011/43011), done.
HEAD is now at 2ade30b7af0e rustPlatform.buildRustPackage: merge custom platforms
$ git merge --no-commit --no-ff d74c8541033b8605367a855b7f88e356ce2f2fe6
Automatic merge went well; stopped before committing as requested
$ nix build --file /nix/store/zjksks2lpr5y4ibpmlq22f5lh7xwzw6j-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/user/.cache/nixpkgs-review/pr-338912/nixpkgs nixpkgs-overlays=/tmp/tmp8s83m3nn' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr system x86_64-linux --argstr nixpkgs-path /home/user/.cache/nixpkgs-review/pr-338912/nixpkgs --argstr nixpkgs-config-path /tmp/tmpz0ogqv9a.nix --argstr attrs-path /home/user/.cache/nixpkgs-review/pr-338912/attrs.nix
error: builder for '/nix/store/p8dbzwgc0ndqr8gvvwk2qbx4aq4mg2m2-picom-pijulius-8.2-unstable-2024-08-30.drv' failed with exit code 1;
       last 10 log lines:
       > Run-time dependency libpcre2-8 found: YES 10.44
       > Run-time dependency epoxy found: YES 1.5.10
       > Run-time dependency dbus-1 found: YES 1.14.10
       > Checking for function "dlopen" : YES
       > Compiler for C supports arguments -fsanitize=fuzzer: NO
       > Program asciidoctor found: NO
       >
       > man/meson.build:3:7: ERROR: Program 'asciidoctor' not found or not executable
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/p8dbzwgc0ndqr8gvvwk2qbx4aq4mg2m2-picom-pijulius-8.2-unstable-2024-08-30.drv'.
error: 1 dependencies of derivation '/nix/store/qm5v4gx1ys7f8hidp885accqsdxfg7dz-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/338912

1 package failed to build:
picom-pijulius
```
