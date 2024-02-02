From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] aliza: init at 1.9.7
Date: Fri, 02 Feb 2024 21:04:43 +0000
Message-ID: <285657.c1924694475@nixpkgs.nixlore.dev>
In-Reply-To: <285657@nixpkgs.nixlore.dev>
References: <285657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285657#issuecomment-1924694475
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error could be improved, but it means that only packages for `pkgs.callPackage` are allowed, so no `libsForQt5.callPackage`. But indeed as @h7x4 suggests, you can likely refactor it to work with a standard `callPackage`, though I'm not 100% sure this would be exactly the same in the end.

> Besides that this is stolen from `nextpnrWithGui`, which does the `libsForQt5.callPackage ../by-name...`.

The extended definition of that is

```nix
  nextpnrWithGui = libsForQt5.callPackage ../by-name/ne/nextpnr/package.nix { ... }
```

Only attributes defined via `pkgs/by-name` need to use `pkgs.callPackage`, there's no restrictions for other attributes. In this case, only `nextpnr` is defined in `pkgs/by-name` (via an implicit `pkgs.callPackage`), `nextpnrWithGui` is not (it merely reuses the same file).
