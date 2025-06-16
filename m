From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: allow opting in to using lld as the linker
Date: Mon, 16 Jun 2025 12:25:04 +0000
Message-ID: <416089.c2976458524@nixpkgs.nixlore.dev>
In-Reply-To: <416089@nixpkgs.nixlore.dev>
References: <416089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416089#issuecomment-2976458524
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For linux it only seems to work with (native) cross compilation at the moment:
```nix
import <nixpkgs> {
  crossSystem = { system = builtins.currentSystem; linker = "lld"; };
}
```
The same should in principle work with `localSystem` as well, but the current linux stdenv bootstrap doesn't like it, unfortunately. Fixing this is probably possible, though I'm not sure which direction is best to pursue. You can either try special casing it more and using GNU binutils until the last stage regardless of `linker` or try to special case it less and disable GNU binutils specific things in bootstrap (gcc and glibc I think) like LTO. Depends mostly on how tied gcc/glibc are to binutils and how hard it is to build lld with gcc early in bootstrap.

Note that because it doesn't just work™ yet, I'm not saying “definitely no“ on this. Getting global lld to work is probably more worthwhile overall regardless.
