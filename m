From: "prtzl" <prtzl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc-arm-embedded-14: init at 14.2.rel1
Date: Fri, 28 Feb 2025 21:42:49 +0000
Message-ID: <373531.c2691595492@nixpkgs.nixlore.dev>
In-Reply-To: <373531@nixpkgs.nixlore.dev>
References: <373531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373531#issuecomment-2691595492
X-GitHub-Login: prtzl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. The issue with patchelf has been found about a year ago and if I remember it had something to do with some of the object files in the toolchain being different (another arch) and then patchelf is run regardles if it's invoked (it's an action performed before the build of the package and is mandatory - some nix stuff in the main build script). We could have fixed the patchelf (yeah no) or keep this for now.  i'll reference the relevant things that happen if I can find them again.

2. I've just ported it to 14.2.rel1 as well (this is how I found your PR) and noticed that your gdb executable does **not** work. The updated toolchain requires a few more changes, some you have noticed:

Add/modify the following packages for the patch lib path:
- `~ ncurses5 -> ncurses6`
- `+ zstd`
- `+ xz`
- `- python39`

Then I noticed that "unwrapped" gdb worked so I figured that python was not needed anymore for the core functionality (tried on some executables). I therefore removed it.

I'll close this PR and open one for mine. Please feel free to check it out and test if everything works (https://github.com/NixOS/nixpkgs/pull/385908).
