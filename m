From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julec: init at 0.1.3
Date: Wed, 19 Mar 2025 06:39:51 +0000
Message-ID: <379891.c2735496318@nixpkgs.nixlore.dev>
In-Reply-To: <379891@nixpkgs.nixlore.dev>
References: <379891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379891#issuecomment-2735496318
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since `julec` is a self-hosting compiler, doesn't this want to now re-compile the `julec` code using the newly built `julec`, then have _that_ be the output of the derivation?

Yes, that'd be the case for implementations like [julec-git](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=julec-git) for example but since `julec` would generate the same IR (with `--opt L2`) and compile it with the same `-p` flag (see [here](https://github.com/julelang/jule/blob/a531725af8d0a04f4006ce472d7f2f216e1942d8/src/julec/compile.jule#L97-L181)), it's just a waste of compiletime here.
