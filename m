From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Mon, 19 Feb 2024 02:53:19 +0000
Message-ID: <289684.r1887466323@nixpkgs.nixlore.dev>
In-Reply-To: <289684@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#pullrequestreview-1887466323
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

My overall opinion is as mentioned in the upstream PR -- I do not believe it makes sense to build from the git source, as the reasoning for doing so is not at all clear.

From this nixpkgs PR:
> However, the tarball contains lots of generated code such as javascript generated from python, python generated from pyqt... It also contained generated man pages.

... why is it bad to have "lots of generated code"? Do you use git sources instead of tarballs for autotools software and recreate the ./configure script, too? What are the *precise* reasons for avoiding "generated code"?

From the upstream ticket:
> Because the release tarball contains some generated js code and pyqt code, patching python code in tarball cannot modify the that generated code.
> 
> For example I want to apply https://github.com/kovidgoyal/calibre/commit/14caed3a6f0f57e172d1eb407703f0e4cc179e11 to fix https://www.mobileread.com/forums/showthread.php?t=359082 before next release.

But this is not a reason to *avoid* generated code. Simply use some generated code, and some patched code. Simplicity itself.

I'm not a NixOS user, but it seems to me like NixOS very often tries to make things intentionally hard for NixOS, and it's not clear *why*.
