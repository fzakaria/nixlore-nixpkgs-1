From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnsproxy: 0.54.0 -> 0.65.2
Date: Wed, 21 Feb 2024 08:50:51 +0000
Message-ID: <287998.c1956162002@nixpkgs.nixlore.dev>
In-Reply-To: <287998@nixpkgs.nixlore.dev>
References: <287998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287998#issuecomment-1956162002
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the contribution. Unfortunately, I can't build this with `nixpkgs-review pr 287998`, whose output is

```
no oauth token
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/287998/head:refs/nixpkgs-review/1
remote: Enumerating objects: 14, done.
remote: Counting objects: 100% (8/8), done.
remote: Total 14 (delta 8), reused 8 (delta 8), pack-reused 6
Unpacking objects: 100% (14/14), 3.15 KiB | 461.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
 + 1c7ec861d1de...76f0737593d0 refs/pull/287998/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/vagrant/.cache/nixpkgs-review/pr-287998/nixpkgs 8b5828213f4e22e24d8e461fe24513e5b86564b7
Preparing worktree (detached HEAD 8b5828213f4e)
Updating files: 100% (39630/39630), done.
HEAD is now at 8b5828213f4e Merge pull request #288982 from fabaff/aiohue-bump
$ git merge --no-commit --no-ff 76f0737593d02f0506111b421751d9d4c343a9d3
Auto-merging pkgs/tools/networking/dnsproxy/default.nix
Automatic merge went well; stopped before committing as requested
error:
       … while calling the 'listToAttrs' builtin

         at /nix/store/rmc9pzj3fi8nwd93qvgy6s09jnvnx170-nixpkgs-review-2.10.3/lib/python3.11/site-packages/nixpkgs_review/nix/evalAttrs.nix:46:1:

           45|
           46| listToAttrs (concatMap getProperties attrs)
             | ^
           47|

       … while calling the 'concatMap' builtin

         at /nix/store/rmc9pzj3fi8nwd93qvgy6s09jnvnx170-nixpkgs-review-2.10.3/lib/python3.11/site-packages/nixpkgs_review/nix/evalAttrs.nix:46:14:

           45|
           46| listToAttrs (concatMap getProperties attrs)
             |              ^
           47|

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'mainProgram' already defined at /home/vagrant/.cache/nixpkgs-review/pr-287998/nixpkgs/pkgs/tools/networking/dnsproxy/default.nix:27:5

       at /home/vagrant/.cache/nixpkgs-review/pr-287998/nixpkgs/pkgs/tools/networking/dnsproxy/default.nix:29:5:

           28|     maintainers = with maintainers; [ contrun ];
           29|     mainProgram = "dnsproxy";
             |     ^
           30|   };
https://github.com/NixOS/nixpkgs/pull/287998 failed to build: nix --extra-experimental-features nix-command no-url-literals --system x86_64-linux eval --nix-path nixpkgs=/home/vagrant/.cache/nixpkgs-review/pr-287998/nixpkgs nixpkgs-overlays=/tmp/tmpdkm5_azv --json --impure --no-allow-import-from-derivation --expr (import /nix/store/rmc9pzj3fi8nwd93qvgy6s09jnvnx170-nixpkgs-review-2.10.3/lib/python3.11/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /tmp/tmp0hed8jis; }) failed to run, /tmp/tmp0hed8jis was stored inspection
$ git worktree remove -f /home/vagrant/.cache/nixpkgs-review/pr-287998/nixpkgs

```

There is also https://github.com/NixOS/nixpkgs/pull/288686 which tried to update dnsproxy to 0.65.0
