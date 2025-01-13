From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Mon, 13 Jan 2025 15:23:01 +0000
Message-ID: <359984.r2546981448@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#pullrequestreview-2546981448
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the PR! Me and @hsjobeki reviewed this PR more closely together in a call and agreed on this feedback:
- The new `newScope` attribute argument and the removal of `...` from `packagesFromDirectoryRecursive` looks good to us.
- However, the `recurseIntoDirectory` concept feels a bit messy and hard to understand (we didn't quite get it in our ~1 hour of reviewing this PR together). In particular:
  - It's unclear what `processDir` does based on the documentation
  - `recurseArgs` has unclear motivation, is not tested and is missing example documentation.

In alignment with the [one PR for each change](https://github.com/NixOS/nixpkgs/tree/master/lib#make-one-pr-for-each-change) `lib` PR guideline, we think this PR should defer the `recurseIntoDirectory` and `recurseArgs` introduction to a separate PR that clearly states motivation for the new interfaces and adds missing docs with examples.

Also note that there's now [separate Nixpkgs release notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2505.section.md#nixpkgs-library-sec-nixpkgs-release-2505-lib) where you need to note the `lib` changes, which is the cause of the merge conflict.
