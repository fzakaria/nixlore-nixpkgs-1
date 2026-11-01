From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: `"${pkg}/bin/${pkg.meta.mainProgram}"` -> `"${lib.getExe pkg}"`
Date: Sun, 01 Nov 2026 17:08:15 +0000
Message-ID: <318290.c6561137518@nixpkgs.nixlore.dev>
In-Reply-To: <318290@nixpkgs.nixlore.dev>
References: <318290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318290#issuecomment-6561137518
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recreated the PR on the current master/staging common ancestor

different this time:

* I used `GIT_DIFF_OPTS='-u20' git -c interactive.singleKey=true add --patch` (for extra context) to filter the changes. It took an hour along with some boppin uk garage.
  * These are the unapplied changes from the first commit: https://gist.github.com/pbsds/41aec63c1cb2a24be6434ce7b26db5a2
  * These are the unapplied changes from the second commit: https://gist.github.com/pbsds/87e1657f305654b5a7da1485136fcc09
* I used `git merge-tree "upstream/staging-next" HEAD` and `git merge-tree "upstream/staging" HEAD` to find and revert conflicting files.
* I fixed eval failures raised by GHA and local `nix-env` evals.
  * It was mainly missing `lib` includes
  * one instance of the resulting `lib.getExe` getting a string as input instead of a derivation.
  * one instance of `lib.getExe getconf` raising a warning because `glibc` has no `meta.mainProgram`. (happened in [`pkgs/by-name/gi/gitlab/package.nix`](https://github.com/NixOS/nixpkgs/compare/d0776cf889df2be9a6770ce865c0890a4f03f334..89ca08f39f89b59b93980a020823a9e70949d82f))
* The GHA eval reports now include "removed packages" which include eval failures, as such we can now merge this with more confidence than we could two years ago.

This took the PR from:

https://github.com/user-attachments/assets/1381f72c-e80f-46c8-bb2e-8fc1ab12f573

to

https://github.com/user-attachments/assets/eb9b0f72-fafa-4897-807b-f99153e82481

(no llms were involved, in case you're wondering)
