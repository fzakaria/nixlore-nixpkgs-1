From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flip the default value of `ignoreCompilationError` to `false` for Emacs package
Date: Wed, 28 Aug 2024 08:18:11 +0000
Message-ID: <335442.c2314644635@nixpkgs.nixlore.dev>
In-Reply-To: <335442@nixpkgs.nixlore.dev>
References: <335442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335442#issuecomment-2314644635
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if we force native compilation globally

To be clear, native compilation is enabled by default.  However, currently native compilation errors are ignored.  This issue wants to make `nix build` fail if there are native compilation errors.

> What is the percentage of these machine-generated packages that will break

There are about 6200 packages in `emacsPackages`.  I already said above that 12.7% of them will be broken by this.  So there are about 780 broken ones.

I find that if `org` is fixed (overriding its `ignoreCompilationError` to `true`), the number decreases to 558.  If `helm` is also fixed (overriding its ` ignoreCompilationError` to `true`), the number decreases to only **382**.  That's promising!

> How hard will be to fix them

I have not touched that too much so I am not sure.

My first [fix][1] is for `codesearch` errors about missing a dependency `dash`.  I sent a PR yesterday and it is merged today.  That is an easy fix and I guess there are many easy fixes like that.

For hard ones, we can file upstream issues to ask for help.  The last resort is restoring to the current state, meaning overriding their `ignoreCompilationError` to `true`.

> What is expected to happen when we switch to a new version of Emacs?
> 
> I guess that newer versions of Emacs will become progressively stricter, therefore some packages will switch to a state of "broken in the newer Emacs".

IMHO, it is important to figure out whether there are false negatives, meaning the package can still be used properly even if there are native compilation errors.  Assuming there are no false negatives, then we, as package maintainers of Nixpkgs, should fix all of them.

[1]: https://github.com/abingham/emacs-codesearch/pull/14
