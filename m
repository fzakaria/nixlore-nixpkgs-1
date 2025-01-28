From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] stdenv: add no-broken-symlinks hook
Date: Tue, 28 Jan 2025 16:10:25 +0000
Message-ID: <370750.c2619442475@nixpkgs.nixlore.dev>
In-Reply-To: <370750@nixpkgs.nixlore.dev>
References: <370750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370750#issuecomment-2619442475
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I tried to fix `libgccjit` but I’m not sure where the phases for it are defined (I get lost in the `wrapCC` and actual GCC expressions). Any ideas?

I also tried to reproduce the `qemu` failure but I must have been using the wrong commit because my builds consistently got stuck in the `checkPhase` of one of the dependencies.

As for `linux` — are those symlinks safe to remove, or is it a problem they don’t exist? I can just disable the hook for the package, but that punts it down the road.
