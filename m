From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic-client: init at unstable-2024-02-08
Date: Wed, 13 Mar 2024 10:31:45 +0000
Message-ID: <274481.c1994062002@nixpkgs.nixlore.dev>
In-Reply-To: <274481@nixpkgs.nixlore.dev>
References: <274481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274481#issuecomment-1994062002
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Hayajiro I believe I haven't checked the most obvious place (upstream `package.nix`) before opening this PR, thanks!
So now it should support `darwin` and I splitted it into two derivations (`atticd` and `atticadm` are together since they are the same crate), I hope that overriding `attic-client` as I did is a viable approach with the new `by-name` nixpkgs structure, I took a look at the manual and at the RFC but I didn't find anything about what to do in these cases.

Also I updated `version` to `0.1.0` as in the upstream derivation, even though there are no releases or tags in the upstream repository, so I'm still using a commit hash as `fetchFromGitHub`'s `rev`.

@zhaofengli let me know if you want to be added between nixpkgs maintainers please.
```
~/projects/aciceri/nixpkgs:attic λ nix run n#nixpkgs-review -- pr 274481
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/274481/head:refs/nixpkgs-review/1
remote: Enumerating objects: 2602, done.
remote: Counting objects: 100% (1927/1927), done.
remote: Compressing objects: 100% (218/218), done.
remote: Total 2602 (delta 1794), reused 1794 (delta 1700), pack-reused 675
Receiving objects: 100% (2602/2602), 1.68 MiB | 2.87 MiB/s, done.
Resolving deltas: 100% (1867/1867), completed with 509 local objects.
From ssh://github.com/NixOS/nixpkgs
   3f86dedcc507..e03bb0684816  master                -> refs/nixpkgs-review/0
 + 71fac07422fd...55e901105312 refs/pull/274481/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/ccr/.cache/nixpkgs-review/pr-274481-4/nixpkgs e03bb0684816e4cf695cde15c8ce8cec8b10b571
Preparing worktree (detached HEAD e03bb0684816)
Updating files: 100% (40435/40435), done.
HEAD is now at e03bb0684816 Merge pull request #295537 from patka-123/pest_2.34.2
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/ccr/.cache/nixpkgs-review/pr-274481-4/nixpkgs nixpkgs-overlays=/tmp/tmp9wgwoatz -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 55e9011053120da8f79de07748674b7c8b6999a9
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/ccr/.cache/nixpkgs-review/pr-274481-4/nixpkgs nixpkgs-overlays=/tmp/tmp9wgwoatz -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
2 packages added:
attic-client (init at 0.1.0) attic-server (init at 0.1.0)

$ nix build --nix-path nixpkgs=/home/ccr/.cache/nixpkgs-review/pr-274481-4/nixpkgs nixpkgs-overlays=/tmp/tmp9wgwoatz --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/ccr/.cache/nixpkgs-review/pr-274481-4/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/274481

2 packages built:
attic-client attic-server

$ /nix/store/6r0bm8shswm9v08kzvq24ib48mx3kxmn-nix-2.18.1/bin/nix-shell /home/ccr/.cache/nixpkgs-review/pr-274481-4/shell.nix --nix-path nixpkgs=/home/ccr/.cache/nixpkgs-review/pr-274481-4/nixpkgs nixpkgs-overlays=/tmp/tmp9wgwoatz
```
