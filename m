From: "akirak" <akirak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flip the default value of `ignoreCompilationError` to `false` for Emacs package
Date: Fri, 30 Aug 2024 08:51:36 +0000
Message-ID: <335442.c2320536127@nixpkgs.nixlore.dev>
In-Reply-To: <335442@nixpkgs.nixlore.dev>
References: <335442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335442#issuecomment-2320536127
X-GitHub-Login: akirak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jian-lin I think you are right on your view here. Many packages fail to compile because of upstream issues. 

As a user of my own Nix-based build machinery for Emacs, I either avoid bad packages or work around issues locally. I have worked around only 10-20 packages I think. If you I wish, I can send PRs to those repositories.

While it's good to contribute to individual packages to fix those upstream issues (even without Nix), you should be aware that it is impossible to cover 100% of the auto-generated packages. Packaging issues are constantly produced by authors, and not all maintainers merge PRs immediately. This also implies that some packages in nixpkgs can be insecure. This is why I am working on [my project](https://github.com/emacs-twist) to **not** auto-update all packages and let the user control individual package sources instead.

> I guess that newer versions of Emacs will become progressively stricter, therefore some packages will switch to a state of "broken in the newer Emacs".

In my experience, correct packages build successfully even with the latest byte compiler unless you set `byte-compile-error-on-warn` to t. Most failing packages either have insufficient dependencies or contain code errors. Note that some packages are actually broken, e.g. due to abusing internals of another package which has caused breakage later, and you can't work around such a case unless you fork the package. If the author/maintainer doesn't accept your PR, I think the package should be marked as broken.

Also note that some large packages may have an optional dependency, which can be huge or broken but not required for using core features (like indium for lispy). In such a situation, I make a stripped version of the package by removing source files that depend on the problematic dependency. This will not work for nixpkgs. It's hard to properly handle optional dependencies in Emacs Lisp, so package split would be a better fit. However, the author may not agree with this decision.
