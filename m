From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] default-gcc-version: 12 -> 13 if stdenv.isAarch64
Date: Thu, 07 Dec 2023 22:59:24 +0000
Message-ID: <272674.c1846236299@nixpkgs.nixlore.dev>
In-Reply-To: <272674@nixpkgs.nixlore.dev>
References: <272674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272674#issuecomment-1846236299
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But not on aarch64-linux??

Correct; I don't have enough `aarch64-linux` builders to test that.  It is a Hydra-built platform, so I don't want to cause unknown amounts of breakage there.

For the non-Hydra platforms (`powerpc64le`, `mips*`, etc), well, those of us who run those platforms sort of expect breakage from version bumps.  Goes with the territory.  FWIW I fixed all the breakage on `powerpc64le` and `mips64el` for the packages I use (a lot on `powerpc64le`, but for `mips64el` just the stuff my routers run) and I have been running a gcc13-built system on those machines for two weeks now.
