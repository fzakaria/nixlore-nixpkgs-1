From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Wed, 09 Oct 2024 07:50:27 +0000
Message-ID: <346043.c2401592331@nixpkgs.nixlore.dev>
In-Reply-To: <346043@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#issuecomment-2401592331
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On aarch64-darwin:

```
nixpkgs-review pr 346043
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs staging:refs/nixpkgs-review/0 pull/346043/head:refs/nixpkgs-review/1
From github.com:NixOS/nixpkgs
   4148b30a3bcd..4b2bd471035c  staging               -> refs/nixpkgs-review/0
 + f9c8afde1aae...4112f1a680a0 refs/pull/346043/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /Users/sirio/.cache/nixpkgs-review/pr-346043/nixpkgs 4b2bd471035c6c27ddaf9038dbc5b0ac23e72cc7
Preparing worktree (detached HEAD 4b2bd471035c)
Updating files: 100% (43567/43567), done.
HEAD is now at 4b2bd471035c Merge staging-next into staging
$ git merge --no-commit --no-ff 4112f1a680a09282bc299c471b77602634d3af46
Auto-merging pkgs/build-support/cc-wrapper/default.nix
Auto-merging pkgs/top-level/aliases.nix
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
error:
       … while calling the 'listToAttrs' builtin

         at /nix/store/vixjgcnc8br92cnf4n3vyzq7fklakfih-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/evalAttrs.nix:46:1:

           45|
           46| listToAttrs (concatMap getProperties attrs)
             | ^
           47|

       … while calling the 'concatMap' builtin

         at /nix/store/vixjgcnc8br92cnf4n3vyzq7fklakfih-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/evalAttrs.nix:46:14:

           45|
           46| listToAttrs (concatMap getProperties attrs)
             |              ^
           47|

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: ocamlformat 0.24.1 is not available for OCaml 5.2.0
https://github.com/NixOS/nixpkgs/pull/346043 failed to build: nix --extra-experimental-features nix-command no-url-literals --system aarch64-darwin eval --nix-path nixpkgs=/Users/sirio/.cache/nixpkgs-review/pr-346043/nixpkgs nixpkgs-overlays=/var/folders/x8/z7bw1b814j901l6lvgyk_0qm0000gn/T/tmp8gowrram --json --impure --no-allow-import-from-derivation --expr (import /nix/store/vixjgcnc8br92cnf4n3vyzq7fklakfih-nixpkgs-review-2.10.5/lib/python3.12/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /var/folders/x8/z7bw1b814j901l6lvgyk_0qm0000gn/T/tmpa6vjy8rk; }) failed to run, /var/folders/x8/z7bw1b814j901l6lvgyk_0qm0000gn/T/tmpa6vjy8rk was stored inspection
$ git worktree remove -f /Users/sirio/.cache/nixpkgs-review/pr-346043/nixpkgs

Error: exit status 1
```
