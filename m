From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trace: warning while doing nix-env -u
Date: Wed, 21 Aug 2024 20:10:55 +0000
Message-ID: <306276.c2302929175@nixpkgs.nixlore.dev>
In-Reply-To: <306276@nixpkgs.nixlore.dev>
References: <306276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306276#issuecomment-2302929175
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is caused by some packages starting to use `lib.warn` for deprecations:
> 
> https://github.com/NixOS/nixpkgs/blob/e5d9b197e9f13b29ca797e6a0aab21840eab64d4/pkgs/top-level/aliases.nix#L777

What if they did something like the following?

```nix
  lxd = pkgs.lxd-lts // { outPath = lib.warn "lxd has been renamed to lxd-lts" lxd-lts.outPath; }
```

This doesn't cover everything; this should probably be handled by a function that adds it to all the outputs, so that a warning is emitted on instantiation, and not on attributes like `name`, `version`, `type` and `meta`.
