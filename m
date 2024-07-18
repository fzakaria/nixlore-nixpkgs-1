From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Carla package segfault
Date: Thu, 18 Jul 2024 18:33:43 +0000
Message-ID: <328241.c2237244091@nixpkgs.nixlore.dev>
In-Reply-To: <328241@nixpkgs.nixlore.dev>
References: <328241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328241#issuecomment-2237244091
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have the same segfault as me, this is most likely due to https://github.com/NixOS/nixpkgs/issues/326333, which is fixed by https://github.com/NixOS/nixpkgs/pull/325893, which hasn't reached `master` or `nixos-unstable`, yet.

Doing a `strace` of `nix run 'nixpkgs/master#carla'` on my system, I don't see the failing `mkdir`, but with GDB I can see that the segfault comes from PyQt 5.15.9 code.

Is that the same for you?
