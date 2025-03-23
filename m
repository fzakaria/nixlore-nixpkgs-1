From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiosonos: init at 0.1.9
Date: Sun, 23 Mar 2025 20:30:01 +0000
Message-ID: <392060.rc2009228194@nixpkgs.nixlore.dev>
In-Reply-To: <392060.rc2008989075@nixpkgs.nixlore.dev>
References: <392060@nixpkgs.nixlore.dev> <392060.rc2008989075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392060#discussion_r2009228194
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiosonos/default.nix b/pkgs/development/python-modules/aiosonos/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "aiosonos"
> +    "aiosonos.api"
> +  ];
> +
> +  meta = with lib; {


The actual main point about `with` is to avoid surprises, such as accidentally shadowing a `with` reference with a `let` binding.

The performance argument usually only applies in `lib` itself, where variable references may be evaluated many many times. For any individual package, you won't see a difference. For the whole of Nixpkgs, maybe, but requires refactor tooling to determine.

Many `with lib;` lookups in hot code => 22% slower
```console
$ hyperfine -- "nix-instantiate --eval --expr \"let many = builtins.genList (x: x) 5000; in with import <nixpkgs/lib> // { a = 1; b = 0; }; foldl' (leftAcc: elem: leftAcc + length (filter (x: x == a) many)) 0 many\""
Benchmark 1: nix-instantiate --eval --expr "let many = builtins.genList (x: x) 5000; in with import <nixpkgs/lib> // { a = 1; b = 0; }; foldl' (leftAcc: elem: leftAcc + length (filter (x: x == a) many)) 0 many"
  Time (mean ± σ):      1.174 s ±  0.032 s    [User: 1.030 s, System: 0.141 s]
  Range (min … max):    1.156 s …  1.263 s    10 runs
 

$ hyperfine -- "nix-instantiate --eval --expr \"let lib = import <nixpkgs/lib>; inherit (lib) foldl' length filter; many = builtins.genList (x: x) 5000; a = 1; b = 0; in foldl' (leftAcc: elem: leftAcc + length (filter (x: x == a) many)) 0 many\""
Benchmark 1: nix-instantiate --eval --expr "let lib = import <nixpkgs/lib>; inherit (lib) foldl' length filter; many = builtins.genList (x: x) 5000; a = 1; b = 0; in foldl' (leftAcc: elem: leftAcc + length (filter (x: x == a) many)) 0 many"
  Time (mean ± σ):     960.7 ms ±   8.1 ms    [User: 819.6 ms, System: 139.3 ms]
  Range (min … max):   955.8 ms … 983.2 ms    10 runs
```
