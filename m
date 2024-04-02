From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv: default fixupPhase bails if setuid files got installed
Date: Tue, 02 Apr 2024 04:42:54 +0000
Message-ID: <300635.c2031073804@nixpkgs.nixlore.dev>
In-Reply-To: <300635@nixpkgs.nixlore.dev>
References: <300635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300635#issuecomment-2031073804
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me copy from _stdenv_ chat:
> With kernel ≥6.6 and glibc 2.39, lxc's install phase uses fchmodat2, which slips through https://github.com/NixOS/nix/blob/9b88e5284608116b7db0dbd3d5dd7a33b90d52d7/src/libstore/build/local-derivation-goal.cc#L1650-L1663. The fixupPhase then uses fchmodat, which fails.
With older kernel or glibc, setting the suid bit fails in the install phase, which is not treated as fatal, and then the fixup phase does not try to set it again.
