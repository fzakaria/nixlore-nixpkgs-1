From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] calibre: build it from git source instead of tarball
Date: Mon, 19 Feb 2024 04:39:23 +0000
Message-ID: <289684.c1951681632@nixpkgs.nixlore.dev>
In-Reply-To: <289684@nixpkgs.nixlore.dev>
References: <289684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289684#issuecomment-1951681632
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Because the release tarball contains some generated js code and pyqt code, patching python code in tarball cannot modify the that generated code.
> > For example I want to apply [kovidgoyal/calibre@14caed3](https://github.com/kovidgoyal/calibre/commit/14caed3a6f0f57e172d1eb407703f0e4cc179e11) to fix [mobileread.com/forums/showthread.php?t=359082](https://www.mobileread.com/forums/showthread.php?t=359082) before next release.
> 
> But this is not a reason to _avoid_ generated code. Simply use some generated code, and some patched code. Simplicity itself.
> 
> I'm not a NixOS user, but it seems to me like NixOS very often tries to make things intentionally hard for NixOS, and it's not clear _why_.

The whole point is:
- As long as we need to patch the git source, we need to re-run the bootstrap _anyway_.
- The bootstrap is highly non-reproducible as it pulls un-versioned stuff from the internet.
- In nix, random pulls from the internet have to be isolated out and pinned to be reproducible. 

> NixOS very often tries to make things intentionally hard for NixOS

I do agree with this sometimes, that's why I use nix as a package manager on Arch (not NixOS itself) :laughing: in this case, yes, nix intentionally make things harder, but it does so for good reasons: reproducibility.
