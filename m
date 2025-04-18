From: "WheelsForReals" <WheelsForReals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sm64ex
Date: Fri, 18 Apr 2025 20:07:56 +0000
Message-ID: <399793.c2816118890@nixpkgs.nixlore.dev>
In-Reply-To: <399793@nixpkgs.nixlore.dev>
References: <399793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399793#issuecomment-2816118890
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure this is caused by https://github.com/NixOS/nixpkgs/pull/393386

libGL/libGLU/libX11 are no longer propagated by SDL2 anymore and this package appears to have relied on that old behavior. I noticed the same issue for 2ship2harkinian (1.1.2, not sure about older) and sm64coopdx as well.

You should be able to use `overrideAttrs` as a workaround for now. I am unsure if the proper solution is to add only libGL or only libGLU or both, but this is working for me on x86_64-linux:
```nix
(sm64ex.overrideAttrs (oldAttrs: {
  buildInputs = oldAttrs.buildInputs ++ [ libGL ];
}))
```
