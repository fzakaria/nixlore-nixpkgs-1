From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: fix cross compilation
Date: Mon, 30 Dec 2024 06:56:50 +0000
Message-ID: <369171.c2565095389@nixpkgs.nixlore.dev>
In-Reply-To: <369171@nixpkgs.nixlore.dev>
References: <369171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369171#issuecomment-2565095389
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

retargeted to master (yay)

> Can we fetchpatch the change directly instead?

unfortunately not. the bits [commited](https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/32719) upstream don't apply when cherry-picked / fetchpatch. i even tried fetchpatch'ing the relevant commit as well as all the previous commits which would be required to get that commit to cleanly apply, but that creates merge conflicts in the _other_ files touched by that commit chain...

alternative to the in-tree patch (which is the linked commit, applied to 24.3.2 w/ conflicts resolved manually) if you want to avoid it:
- bump to 24.3.2-unstable-xxx (which i think removes some legacy meson options so i'd need to tweak the mesonFlags a bit too).
- add `mesonEmulatorHook` to `nativeBuildInputs`.
- try to write a simpler, nixpkgs-specific patch or even a 2-3 line `substituteInPlace` fix (speculative, don't actually know if we can do what's needed in a simpler manner).
