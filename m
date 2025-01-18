From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Sat, 18 Jan 2025 20:37:40 +0000
Message-ID: <359984.c2599868591@nixpkgs.nixlore.dev>
In-Reply-To: <359984@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#issuecomment-2599868591
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review (again!) @hsjobeki & @infinisil !
Sorry for the slow reply, I've been mainly stuck in bed by migraines  :grimacing: 

> [...] the `recurseIntoDirectory` concept feels a bit messy and hard to understand (we didn't quite get it in our ~1 hour of reviewing this PR together). In particular:
>       
>       * It's unclear what `processDir` does based on the documentation
>       * `recurseArgs` has unclear motivation, is not tested and is missing example documentation.

Duly noted.  FWIW, `recurseArgs` was introduced when starting to reject unknown args: without a dedicated argument, it becomes very inconvenient for a user-provided `recurseIntoDirectory` function to keep any data of its own.  I just hadn't found a usecase compelling-enough to add an example for, where that's needed.

(I said “very inconvenient” because it's technically doable by changing `recurseIntoDirectory` between recursive calls; I'm not sure that would even occur as a possibility to most users.)

> In alignment with the [one PR for each change](https://github.com/NixOS/nixpkgs/tree/master/lib#make-one-pr-for-each-change) `lib` PR guideline, we think this PR should defer the `recurseIntoDirectory` and `recurseArgs` introduction to a separate PR that clearly states motivation for the new interfaces and adds missing docs with examples.

I'm somewhat confused there, since adding open recursion is part of how nested scopes are implemented (at least in this PR) but I can remove it from the public API and simplify as much as possible.

> Also note that there's now [separate Nixpkgs release notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2505.section.md#nixpkgs-library-sec-nixpkgs-release-2505-lib) where you need to note the `lib` changes, which is the cause of the merge conflict.

I'm aware.  I simply haven't rebased yet, so it's easier to see which changes are introduced between reviews.
