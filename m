From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfm: use upstream patch, use `finalAttrs` pattern and remove `with lib;`
Date: Mon, 06 Jan 2025 21:46:22 +0000
Message-ID: <371519.c2573983773@nixpkgs.nixlore.dev>
In-Reply-To: <371519@nixpkgs.nixlore.dev>
References: <371519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371519#issuecomment-2573983773
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create a bunch of clones of me so that I can catch every PR doing it and look for upstream and distro patches to avoid it :)

I do what I can, but there’s only so many hours in the day. Hopefully some of those will get removed on later updates, but probably a lot of them won’t. I try to clean that stuff up when I have to change a package for unrelated reasons, and at some point I may do a treewide sweep to try and get rid of the ones added for GCC 14 / LLVM 19.

One trick I like, when there’s no other alternative, is to guard the flags behind `assert finalAttrs.version == "…"; …` so that they must be checked on the next bump. In this case, however, `fetchpatch`ing the upstream fix seems easy.
