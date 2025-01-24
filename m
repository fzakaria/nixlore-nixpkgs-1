From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 02:30:49 +0000
Message-ID: <365057.r2571279521@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#pullrequestreview-2571279521
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

So, firstly: I think this is definitely the general path we should take, with individual variables for the things that can vary independently, and I hope we can get this ready to land.

This PR is definitely heading in the right direction. As we discussed previously I think the `toolchain` variable is a footgun with the current structure of system elaboration, so I’m happy to see it gone in the current version of this PR (the commit message and PR title need updating, though). I also think it’s a good idea to leave `useLLVM` as the primary interface until we’ve shaken out the issues with these split‐up variables and shown that we can use them to construct toolchains with the various combinations of them that already work (e.g. Clang with and without `libc++`, a la `clangStdenv`/`libcxxStdenv`). We should make sure we don’t have too many variables (things that are actually linked but that we incorrectly let people vary – e.g. see my comments about `unwinderlib` and `rtlib`, though they could be wrong) or too few (things that aren’t linked but that we conflate – e.g. see my comments about a `cxxrtlib` or `cxxabilib` below).

However, I think that the bulk of the work here is making sure that the various conditionals across the tree are checking things that make sense. Since `useLLVM` conflated so many things before, the most important part of making these separate variables work properly and independently is ensuring that those conditions make sense and narrowing down the things they actually care about. Otherwise, we won’t be able to actually vary the values of these new parameters without breaking things. I’ve left comments for the ones I have questions about.

I think that this should be split up into multiple commits, as it currently mixes `lib.systems` changes with adjustments to a bunch of packages across the tree. I’d very much like to see this split into one commit per package, as the correct way to handle each existing `useLLVM` conditional may vary across the tree and it’ll be easier to review and keep track of if they’re individual commits with additional information in the commit messages if necessary. (That would also help land this incrementally, if there are checks that we can’t figure out right now, and allow us to split out any changes that need to go to `staging`.) But at the very least I think it needs to be a separate commit for the `lib` and treewide portions.

Also, I think that the existing conditionals/values are wrong for Windows as it stands, but I don’t know what the correct values for all of them would be. We should make sure MinGW cross keeps working at least, and I believe we also have an LLVM‐based Windows toolchain now; cc @Ericson2314 who knows more about all that than I do.
