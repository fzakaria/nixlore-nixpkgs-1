From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.powernv.boost
Date: Sat, 15 Feb 2025 06:43:24 +0000
Message-ID: <382179.c2660774855@nixpkgs.nixlore.dev>
In-Reply-To: <382179@nixpkgs.nixlore.dev>
References: <382179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382179#issuecomment-2660774855
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be related to `float128` / `long double` equivalence on `powerpc64le` as `nixpkgs` builds `gcc` as:

```nix
  "--with-long-double-128"
  "--with-long-double-format=ieee"
```

I suspect the newer boost did not define `float128`-based overloads until recently.
