From: "Skallwar" <Skallwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] b4: 0.13.0 -> 0.14.0
Date: Mon, 24 Jun 2024 12:15:30 +0000
Message-ID: <322160.c2186440194@nixpkgs.nixlore.dev>
In-Reply-To: <322160@nixpkgs.nixlore.dev>
References: <322160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322160#issuecomment-2186440194
X-GitHub-Login: Skallwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` test is not working:
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
remote: Enumerating objects: 168, done.
remote: Counting objects: 100% (141/141), done.
remote: Compressing objects: 100% (48/48), done.
remote: Total 83 (delta 54), reused 58 (delta 31), pack-reused 0
Unpacking objects: 100% (83/83), 15.43 KiB | 235.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   86e1552f46d6..fc37099c0513  master     -> refs/nixpkgs-review/0
$ git worktree add /home/esteban/.cache/nixpkgs-review/rev-0475143a4796e133954b97697813c7a50a269d26-2/nixpkgs fc37099c05138ee0481554497afde3305ccd6708
Preparing worktree (detached HEAD fc37099c0513)
Updating files: 100% (41799/41799), done.
HEAD is now at fc37099c0513 Merge pull request #320945 from Aleksanaa/eigenpy
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/esteban/.cache/nixpkgs-review/rev-0475143a4796e133954b97697813c7a50a269d26-2/nixpkgs nixpkgs-overlays=/run/user/1000/tmpnxshqv21 -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git worktree remove -f /home/esteban/.cache/nixpkgs-review/rev-0475143a4796e133954b97697813c7a50a269d26-2/nixpkgs
Traceback (most recent call last):
  File "/nix/store/89ax6r73alrwx78yhlbnff1sdmqq886r-nixpkgs-review-2.10.4/bin/.nixpkgs-review-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/89ax6r73alrwx78yhlbnff1sdmqq886r-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/__init__.py", line 10, in main
    cli.main(command, args)
  File "/nix/store/89ax6r73alrwx78yhlbnff1sdmqq886r-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/cli/__init__.py", line 332, in main
    return cast(str, args.func(args))
                     ^^^^^^^^^^^^^^^
  File "/nix/store/89ax6r73alrwx78yhlbnff1sdmqq886r-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/cli/rev.py", line 14, in rev_command
    return review_local_revision(
           ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/89ax6r73alrwx78yhlbnff1sdmqq886r-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/review.py", line 582, in review_local_revision
    review.review_commit(builddir.path, args.branch, commit, staged, print_result)
  File "/nix/store/89ax6r73alrwx78yhlbnff1sdmqq886r-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/review.py", line 310, in review_commit
    self.build_commit(branch_rev, reviewed_commit, staged),
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/89ax6r73alrwx78yhlbnff1sdmqq886r-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/review.py", line 161, in build_commit
    base_packages = list_packages(
                    ^^^^^^^^^^^^^^
  File "/nix/store/89ax6r73alrwx78yhlbnff1sdmqq886r-nixpkgs-review-2.10.4/lib/python3.11/site-packages/nixpkgs_review/review.py", line 398, in list_packages
    raise NixpkgsReviewError(
nixpkgs_review.errors.NixpkgsReviewError: Failed to list packages: nix-env failed with exit code -9
```
