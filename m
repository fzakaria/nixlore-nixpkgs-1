From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: fix structured attributes support
Date: Mon, 17 Jun 2024 17:49:58 +0000
Message-ID: <313005.c2173990024@nixpkgs.nixlore.dev>
In-Reply-To: <313005@nixpkgs.nixlore.dev>
References: <313005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313005#issuecomment-2173990024
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @DontEatOreo, could it be that Nix substituted the derivation output from cache.nixos.org for you? I can’t build azure-functions-core-tools on [683aa7c](https://github.com/NixOS/nixpkgs/commit/683aa7c4e385509ca651d49eeb35e58c7a1baad6) with sandbox enabled on aarch64-darwin.
>
> Did you pass `--check` flag to `nix-build` to actually build the derivation? I.e.
>
> ```
> nix-build --check -A azure-functions-core-tool
> ```
I didn't, but after running `nix-build --check -A azure-functions-core-tools`, I got the `sandbox-exec` error even on commit 683aa7c4e385509ca651d49eeb35e58c7a1baad6 (I don't have `sandbox` set to anything either).

> I just tested on master, and it's broken in the sandbox, but builds with `--no-sandbox`.
>
> @DontEatOreo in your example above you were using `azure-functions-core-tool` without the 's'.
>
> I think it's just: [NixOS/nix#4119](https://github.com/NixOS/nix/issues/4119)

Oh, right. My bad. Sorry about that! 😅

Running the command again with proper package name still fails building:
```console
nix run nixpkgs#nixpkgs-review -- rev HEAD -p azure-functions-core-tools

$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 375, done.
remote: Counting objects: 100% (341/341), done.
remote: Compressing objects: 100% (180/180), done.
remote: Total 375 (delta 219), reused 235 (delta 150), pack-reused 34
Receiving objects: 100% (375/375), 992.53 KiB | 5.06 MiB/s, done.
Resolving deltas: 100% (225/225), completed with 54 local objects.
From https://github.com/NixOS/nixpkgs
   be79f03572ad..36bd9a0872ad  master     -> refs/nixpkgs-review/0
$ git worktree add /Users/DontEatOreo/.cache/nixpkgs-review/rev-683aa7c4e385509ca651d49eeb35e58c7a1baad6/nixpkgs 36bd9a0872ad6fbe2312f6f4b67902cc66739dd3
Preparing worktree (detached HEAD 36bd9a0872ad)
Updating files: 100% (41700/41700), done.
HEAD is now at 36bd9a0872ad Merge pull request #315140 from alexfmpe/ispc-1.24
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/DontEatOreo/.cache/nixpkgs-review/rev-683aa7c4e385509ca651d49eeb35e58c7a1baad6/nixpkgs nixpkgs-overlays=/tmp/tmpfvgw0_uq -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 683aa7c4e385509ca651d49eeb35e58c7a1baad6
Already up to date.
$ nix-env --extra-experimental-features no-url-literals --option system aarch64-darwin -f <nixpkgs> --nix-path nixpkgs=/Users/DontEatOreo/.cache/nixpkgs-review/rev-683aa7c4e385509ca651d49eeb35e58c7a1baad6/nixpkgs nixpkgs-overlays=/tmp/tmpfvgw0_uq -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
The following packages specified with `-p` are not rebuilt by the pull request
azure-functions-core-tools
$ git worktree remove -f /Users/DontEatOreo/.cache/nixpkgs-review/rev-683aa7c4e385509ca651d49eeb35e58c7a1baad6/nixpkgs
```
