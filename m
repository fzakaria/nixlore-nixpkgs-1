From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generic: if `$NIX_BUILD_SHELL` is not bash, setup failed by shopt
Date: Tue, 30 Sep 2025 20:53:00 +0000
Message-ID: <415487.c3353768853@nixpkgs.nixlore.dev>
In-Reply-To: <415487@nixpkgs.nixlore.dev>
References: <415487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415487#issuecomment-3353768853
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I also use zsh, and it has taken me probably a year and a half (including a [discourse post](https://discourse.nixos.org/t/cant-run-nix-shell-in-scripts-rm-not-found/46587) where nobody could help me) to figure out why I can't use nix-shell in scripts,

Can't reproduce. I've used zsh for 15 years and it works just fine.
```
$ ./test.sh 
trace: evaluation warning: undeclared Nixpkgs option set: config.allowUnfreePredicate
trace: evaluation warning: undeclared Nixpkgs option set: config.allowUnfreePredicate
hello


$ bat test.sh
───────┬─────────────────────────────────────────────
       │ File: test.sh
───────┼─────────────────────────────────────────────
   1   │ #!/usr/bin/env nix-shell
   2   │ #!nix-shell -i bash -p bash
   3   │ 
   4   │ echo hello
   5   │ 
───────┴─────────────────────────────────────────────

$ printenv SHELL            
/run/current-system/sw/bin/zsh
```
It's also irrelevant to this issue as this issue is about setting `NIX_BUILD_SHELL`.

But this issue should be moved to the nix repo, as nixpkgs doesn't do much with `NIX_BUILD_SHELL`:

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20NIX_BUILD_SHELL&type=code

While nix does:

https://github.com/NixOS/nix/blob/d76dc2406f1d4108fb459fa61d181c5dcaf0e751/src/nix/nix-build/nix-build.cc#L462

Still, it's not a bug because `nix-shell` is designed to work with bash, not every shell. If you choose to put an incompatible shell in `NIX_BUILD_SHELL` that's on you.

Even the code comment above that explicitly mentions that bash is expected.
```cpp
        /* Figure out what bash shell to use. If $NIX_BUILD_SHELL
           is not set, then build bashInteractive from
           <nixpkgs>. */
        auto shell = getEnv("NIX_BUILD_SHELL");
```
