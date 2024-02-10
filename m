From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hello: "`GLIBC_2.38' not found" when using LD_PRELOAD with the host system's libstdc++ (higher than nixpkgs')
Date: Sat, 10 Feb 2024 10:56:44 +0000
Message-ID: <287764.c1937002674@nixpkgs.nixlore.dev>
In-Reply-To: <287764@nixpkgs.nixlore.dev>
References: <287764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287764#issuecomment-1937002674
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>      I used set it in .zshrc with export LD_PRELOAD=/usr/lib/libstdc++.so.6.

Ok, so it wasn't a Nixpkgs issue, and it wasn't an Archlinux issue either. Thanks for expounding this! The resolution is that `LD_PRELOAD` used this way isn't supported, because it overrides the linker's normal behaviour and force-loads the wrong libstdc++. Btw it probably would've worked if you preloaded libc too (bc in the original description you had the nixpkgs' older libc with archlinux's newer libstdc++)

I think we can close this now.

> so in your case, it isn't even able to detect system's shared object, let alone Nix, I presume? But then, since you're on Arch, your system's and Nix's shared object must have a small version gap? 

The gaps don't matter, what matters is that one must load libstdc++ at least as new as the one used at build/link time

> What you're doing is still not a fix - it's merely a workaround

I'd say there's nothing to work around. `LD_PRELOAD` force-loads the wrong libstdc++ without a compatible libc, so it explicitly breaks the program deployed by nix.
