From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Fri, 10 Jan 2025 11:23:40 +0000
Message-ID: <303849.c2582479471@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2582479471
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not familiar too much with `lib.nixosSystem`, yet. That's flake-specific, right?

It's the same thing as evaluating a nixos system which you can do with `nix-instantiate --eval` from a nixpkgs checkout; I see the same issue there, which is interesting:

```
$ nix-instantiate --eval --arg configuration {} ./nixos -A pkgs.pkgsMusl.stdenv.hostPlatform.libc
glibc
```
