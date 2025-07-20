From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sun, 20 Jul 2025 08:01:12 +0000
Message-ID: <371092.c3094151613@nixpkgs.nixlore.dev>
In-Reply-To: <371092@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#issuecomment-3094151613
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkgsCross.x86_64-linux-mlibc.vim builds and runs beautifully

oh that must be new, termcap (?) stuff was broken when I last tried vim

> The following patch fixes gdbm's build:

This is not actually needed, see below

> This is a bug and should be reported to mlibc.  These functions are POSIX.

This isn't actually a mlibc issue, there's a logic error in gdbm's includes. I have a patch ready to submit to upstream gdbm (I'll submit it soon, I'm trying to set up a proper git send-mail configuration). I've tested it in my local branch and it works great.

The issue is that gdbm mistakenly thinks <strings.h> should only be imported if there's no <string.h>. However, POSIX does allow split <string.h>/<strings.h>, so <string.h> doesn't have to include <strings.h>, and these functions are from <strings.h>. So it's a portability issue in gdbm. It'd likely happen in other platforms (as this is behaviour allowed by POSIX), but I'm not aware of any *yet*. In fact, this is default POSIX behaviour and them being equivalents is basically an extension.
