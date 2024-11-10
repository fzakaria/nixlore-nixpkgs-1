From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnat fails to build on aarch64-linux
Date: Sun, 10 Nov 2024 10:31:16 +0000
Message-ID: <354837.c2466678373@nixpkgs.nixlore.dev>
In-Reply-To: <354837@nixpkgs.nixlore.dev>
References: <354837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354837#issuecomment-2466678373
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We rely on prebuilt binaries of GNAT for bootstrapping purposes, specifically bootstrap binaries originally published by Gentoo. Unfortunately, they are quite old and not available for non x86 platforms.

I'm open to suggestions for an alternative.

- We should probably check what Guix is doing.
- - I'm not aware of a project / practical way to bootstrap GNAT from a plain C compiler.
- AdaCore publishes binaries for their GNAT fork, but it is unfortunately quite difficult to package and annoying to review the source code. Their platform support also isn't exactly comprehensive, so we wouldn't gain that much.
- Fetching another distribution's GNAT package for bootstrapping is always an option, however it can be difficult to get compilers and their runtime libs to work when using a package from a FHS distribution as the base (that's not designed to be installed in a different place).
