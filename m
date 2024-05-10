From: "undefined-moe" <undefined-moe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pypy derivations produce broken python installation for x86_64-linux
Date: Fri, 10 May 2024 20:14:35 +0000
Message-ID: <280855.c2105213806@nixpkgs.nixlore.dev>
In-Reply-To: <280855@nixpkgs.nixlore.dev>
References: <280855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280855#issuecomment-2105213806
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's now 

```
nix-repl> pypy3
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'pypy3.9-7.3.12'
         whose name attribute is located at /nix/store/pw3hllgllk54qir2zvahrdb0a5rrmih4-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'C_INCLUDE_PATH' of derivation 'pypy3.9-7.3.12'

         at /nix/store/pw3hllgllk54qir2zvahrdb0a5rrmih4-source/pkgs/development/interpreters/python/pypy/default.nix:74:3:

           73|
           74|   C_INCLUDE_PATH = lib.makeSearchPathOutput "dev" "include" buildInputs;
             |   ^
           75|   LIBRARY_PATH = lib.makeLibraryPath buildInputs;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: pycparser-2.22 not supported for interpreter pypy
«derivation 
```

on rev ac34158a823c7596e0106c806d0b7df47885fa73.
