From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use pkgconf as our pkg-config implementation
Date: Tue, 17 Nov 2026 17:56:05 +0000
Message-ID: <334195.c6956359784@nixpkgs.nixlore.dev>
In-Reply-To: <334195@nixpkgs.nixlore.dev>
References: <334195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334195#issuecomment-6956359784
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The best idea we came up with was to have .pc files reference their Requires dependencies by absolute path, so they'd be picked up by Nix's reference scanning and included in the build closure. This is not something that any pkg-config implementation currently supports, so we would need to try to change that.
> 
> Both `pkg-config` and `pkgconf` support specifying dependencies in `Requires.private` via absolute paths. Were you referring to some other functionality missing?
> 
> I was thinking that to solve this problem it would be enough to write a program that replaces all pkgs listed in `Requires.private` with absolute paths and then add something like `autoPatchPcHook` that runs it to the necessary packages. `pkgconf` (but not `pkg-config`) has `--path` option that prints the absolute path of the `.pc` file that would be used for a given package so the program could shell out to avoid rewriting the resolution logic. Would this work or is there something I'm missing?

unfortunately, as of the newly released pkgconf 3.0.11, this is explicitly forbidden by pkgconf: https://github.com/pkgconf/pkgconf/blob/pkgconf-3.0.11/NEWS. upstream seems to consider this a non-feature that they never wished to support.
