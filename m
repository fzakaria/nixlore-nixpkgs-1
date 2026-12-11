From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddnet: use mold over ld.gold
Date: Fri, 11 Dec 2026 15:59:20 +0000
Message-ID: <600261.c7626418960@nixpkgs.nixlore.dev>
In-Reply-To: <600261@nixpkgs.nixlore.dev>
References: <600261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600261#issuecomment-7626418960
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > No good reason to use mold either.
> 
> My logic is that the package auto-detects mold -> lld -> gold, so using the default linker (instead of mold) is going against the package's wishes a little bit.

I think this is more about ensuring mold gets picked if it is available. gold is the default that is most likely to be available on a Linux platform which is why it is picked last. Perhaps we can ask upstream what they wish.

While gold is deprecated I assume we are going to solve this centrally in stdenv ny adopting a different linker there if gold is actually dropped.
