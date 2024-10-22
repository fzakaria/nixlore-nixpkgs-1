From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: Fix and document the removal of the local `.overrideAttrs` attribute
Date: Tue, 22 Oct 2024 09:41:18 +0000
Message-ID: <350127.c2428795349@nixpkgs.nixlore.dev>
In-Reply-To: <350127@nixpkgs.nixlore.dev>
References: <350127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350127#issuecomment-2428795349
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @trofi I'll fix it as well.
>
> Would you mind sharing how you found those evaluation errors in `<pkg>.tests`? The nixpkgs-review PR ([Mic92/nixpkgs-review#397](https://github.com/Mic92/nixpkgs-review/pull/397)) to examine them hasn't been merged yet.

I'm using this script: https://github.com/trofi/nixpkgs-overlays/blob/main/lib/all-attrs-iter.bash and run it as:
```
$ ./all-attrs-iter.bash -I nixpkgs=~/n --arg maxDepth 4 --arg verbose 3 --arg ignoreDrvAttrs false
```
`~/n` contains `nixpkgs` from `staging` branch. The caveat is that I have a bunch of patches against `nixpkgs` to skip other known eval failures.
