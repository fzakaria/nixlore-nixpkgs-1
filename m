From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.systems.equals` is inefficient
Date: Wed, 02 Jul 2025 07:57:38 +0000
Message-ID: <421579.c3026850771@nixpkgs.nixlore.dev>
In-Reply-To: <421579@nixpkgs.nixlore.dev>
References: <421579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421579#issuecomment-3026850771
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though it’s worth noting that lib.systems.equals is often the wrong thing.

AFAICT the worst offender that slows down the bootstrap is gcc (it can be measured with the new eval profiler). There are plenty of redundant calls to this function there: https://github.com/NixOS/nixpkgs/blob/da5083d112ff9b1ce24e7e863429922a4732ddde/pkgs/development/compilers/gcc/all.nix#L29

And since gcc gets evaluated a bunch of times for bootstrapping this works out to be quite significant. One trivial thing we could do to mitigate this is at least compute it only once (at not 3 times with the same arguments).
