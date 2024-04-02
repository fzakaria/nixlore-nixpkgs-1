From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: default fixupPhase bails if setuid files got installed
Date: Tue, 02 Apr 2024 00:24:57 +0000
Message-ID: <300635.c2030844251@nixpkgs.nixlore.dev>
In-Reply-To: <300635@nixpkgs.nixlore.dev>
References: <300635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300635#issuecomment-2030844251
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh hi, this is caused by nix having an extremely silly seccomp policy that blocks chmod with the sticky bit. the thing is though, it is *blatantly* possible to bypass (consider .... the *open* syscall, which it doesn't block at all), and has zero security purpose. we should honestly just delete this failed attempt at sandboxing.

https://github.com/NixOS/nix/blob/8b16cced18925aa612049d08d5e78eccbf0530e4/src/libstore/build/local-derivation-goal.cc#L1650-L1663

The policy is supposed to stop you from creating setuid files, which normal users are allowed to do and it will let other users become them. However, a) it doesn't work and b) these perms are supposed to get wiped after the build finishes anyway and c) doesn't present any obvious security exposure to me. (i would be ... overall suspicious of security holes in the sandbox around this stuff, but i don't think there is one here)
