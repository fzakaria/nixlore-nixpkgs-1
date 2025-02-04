From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modify Documentation: generating and installnig shell completion files when cross-compiling
Date: Tue, 04 Feb 2025 15:38:22 +0000
Message-ID: <379330.c2634345302@nixpkgs.nixlore.dev>
In-Reply-To: <379330@nixpkgs.nixlore.dev>
References: <379330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379330#issuecomment-2634345302
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, this could mean that a package which fails to build on the builder will fail to cross-compile to any other target (due to having the failing build package in its closure), even if it otherwise would have compiled successfully.

In practice, people are almost always cross compiling from better supported systems to worse ones.  It would be possible to fall back to either not generating the completions, or emulating, in the rare case that the build machine can't build the package, especially if we could encapsulate this into some sort of helper, which would be preferable to documentation if possible.

> I also think it could potentially be broken if the files reference the buildPackage executable as part of their completion script, instead of $out/bin/<cross-compiled-program>.

This could also be checked for by such a helper.
