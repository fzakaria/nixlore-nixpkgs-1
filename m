From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] libunistring: 1.1 -> 1.2
Date: Tue, 02 Jul 2024 13:20:42 +0000
Message-ID: <291282.c2203142945@nixpkgs.nixlore.dev>
In-Reply-To: <291282@nixpkgs.nixlore.dev>
References: <291282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291282#issuecomment-2203142945
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix run nixpkgs#nixpkgs-review -- pr 291282 --post-result

$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs staging:refs/nixpkgs-review/0 pull/291282/head:refs/nixpkgs-review/1
remote: Enumerating objects: 12098, done.
remote: Counting objects: 100% (7888/7888), done.
remote: Compressing objects: 100% (2234/2234), done.
remote: Total 12098 (delta 6532), reused 6429 (delta 5466), pack-reused 4210
Receiving objects: 100% (12098/12098), 9.00 MiB | 3.44 MiB/s, done.
Resolving deltas: 100% (8401/8401), completed with 1673 local objects.
From https://github.com/NixOS/nixpkgs
   b2e0a5c33ce0..1efa50ad0fb4  staging               -> refs/nixpkgs-review/0
 + 53d07c4ffc88...7b560a8000ed refs/pull/291282/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /Users/DontEatOreo/.cache/nixpkgs-review/pr-291282/nixpkgs 1efa50ad0fb4cf3bb7e28a21032a4e5ba824e12f
Preparing worktree (detached HEAD 1efa50ad0fb4)
Updating files: 100% (41944/41944), done.
HEAD is now at 1efa50ad0fb4 Merge pull request #294072 from r-ryantm/auto-update/flatbuffers
$ git merge --no-commit --no-ff 7b560a8000ed388c72904cdc13fd41c35566f1c4
Auto-merging pkgs/development/libraries/libunistring/default.nix
Automatic merge went well; stopped before committing as requested
error:
       … while calling the 'listToAttrs' builtin

         at /nix/store/7rsd76zsz0w8brypff8rzkja04ny9gw2-nixpkgs-review-2.10.5/lib/python3.11/site-packages/nixpkgs_review/nix/evalAttrs.nix:46:1:

           45|
           46| listToAttrs (concatMap getProperties attrs)
             | ^
           47|

       … while calling the 'concatMap' builtin

         at /nix/store/7rsd76zsz0w8brypff8rzkja04ny9gw2-nixpkgs-review-2.10.5/lib/python3.11/site-packages/nixpkgs_review/nix/evalAttrs.nix:46:14:

           45|
           46| listToAttrs (concatMap getProperties attrs)
             |              ^
           47|

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: `nu_plugin_regex` is no longer compatible with the current Nushell release.
https://github.com/NixOS/nixpkgs/pull/291282 failed to build: nix --extra-experimental-features nix-command no-url-literals --system aarch64-darwin eval --nix-path nixpkgs=/Users/DontEatOreo/.cache/nixpkgs-review/pr-291282/nixpkgs nixpkgs-overlays=/tmp/tmpjn_513rt --json --impure --no-allow-import-from-derivation --expr (import /nix/store/7rsd76zsz0w8brypff8rzkja04ny9gw2-nixpkgs-review-2.10.5/lib/python3.11/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /tmp/tmpeitkxg3h; }) failed to run, /tmp/tmpeitkxg3h was stored inspection
$ git worktree remove -f /Users/DontEatOreo/.cache/nixpkgs-review/pr-291282/nixpkgs
```

https://github.com/NixOS/nixpkgs/blob/f47d12c0cc575cbf4b854c16905a8539a606f345/pkgs/shells/nushell/plugins/default.nix#L8
