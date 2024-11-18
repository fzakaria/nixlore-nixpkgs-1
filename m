From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php.overrideAttrs throws an error for ({ }) and (final: prev: { }) overrides
Date: Mon, 18 Nov 2024 04:31:40 +0000
Message-ID: <356639.c2481929887@nixpkgs.nixlore.dev>
In-Reply-To: <356639@nixpkgs.nixlore.dev>
References: <356639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356639#issuecomment-2481929887
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This patch](https://github.com/Jaculabilis/nixpkgs/commit/f7ab39e5253c9a8dd54cef748228976ffd0a8319) solves the immediate problem of `overrideAttrs` exploding:

```
nix-repl> pkgs = import ./. { }

nix-repl> pkgs.php
«derivation /nix/store/2j0bvq7zlf4s2fsrdyv55y0mr7zlpsjf-php-with-extensions-8.2.25.drv»

nix-repl> pkgs.php.overrideAttrs (prev: { })
«derivation /nix/store/2j0bvq7zlf4s2fsrdyv55y0mr7zlpsjf-php-with-extensions-8.2.25.drv»

nix-repl> pkgs.php.overrideAttrs (final: prev: { })
«derivation /nix/store/2j0bvq7zlf4s2fsrdyv55y0mr7zlpsjf-php-with-extensions-8.2.25.drv»

nix-repl> pkgs.php.overrideAttrs ({ })              
«derivation /nix/store/2j0bvq7zlf4s2fsrdyv55y0mr7zlpsjf-php-with-extensions-8.2.25.drv»
```

It's a little odd to me that what comes back from `pkgs.php` is actually a `php-with-extensions`, whereas the override receives just the `php` package found at `pkgs.php.unwrapped`:

```
nix-repl> (pkgs.php.overrideAttrs (final: prev: { meta = prev.meta // { potato = final.pname; }; })).meta.potato
"php"
```

I feel like this should actually be `overridePhpAttrs` so as not to shadow the stdenv `overrideAttrs` &mdash; but I'm not a maintainer, so my opinion doesn't count for much on that.
