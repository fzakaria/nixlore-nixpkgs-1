From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.mingwW64.bash
Date: Mon, 09 Mar 2026 20:52:24 +0000
Message-ID: <333338.c4026840533@nixpkgs.nixlore.dev>
In-Reply-To: <333338@nixpkgs.nixlore.dev>
References: <333338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333338#issuecomment-4026840533
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bash on Windows needs POSIX emulation, due to its unsurprising use of lots of POSIX calls. mingwW64 does not come with any POSIX emulation.

The MSYS2 project actually separates things into [environments](https://www.msys2.org/docs/environments/), one of them, the `msys2` environment, includes POSIX emulation via a [fork of Cygwin](https://github.com/msys2/msys2-runtime). That means [Bash is packaged for msys2](https://github.com/msys2/MSYS2-packages/blob/master/bash/PKGBUILD).

But it _is not_ packaged for mingwW64, because that environment only provides msvcrt, and not Cygwin's POSIX emulation. Therefore, I'd argue similarly that `pkgsCross.mingwW64.bash` won't/shouldn't work in nixpkgs, while `pkgsCross.cygwin.bash` does/should. Maybe I'm wrong, because I could imagine hacking up the cross-compile infrastructure and Bash package to make it work, but I'm currently on the side of it being a bad idea.
