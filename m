From: "Mastermindaxe" <Mastermindaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `enableFakechroot` doesn't work on darwin
Date: Mon, 15 Jul 2024 11:18:48 +0000
Message-ID: <327311.c2228262058@nixpkgs.nixlore.dev>
In-Reply-To: <327311@nixpkgs.nixlore.dev>
References: <327311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327311#issuecomment-2228262058
X-GitHub-Login: Mastermindaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-sun-will-rise-tomorrow Works like a charm under darwin:
```
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'enableFacechroot-doesn-t-work-on-darwin-.tar.gz'
         whose name attribute is located at /nix/store/mm46ykxk6nfggnfbhnry3lhi9zd9cfq3-source/pkgs/stdenv/generic/make-derivation.nix:334:7

       … while evaluating attribute 'buildCommand' of derivation 'enableFacechroot-doesn-t-work-on-darwin-.tar.gz'

         at /nix/store/mm46ykxk6nfggnfbhnry3lhi9zd9cfq3-source/pkgs/build-support/trivial-builders/default.nix:68:16:

           67|         enableParallelBuilding = true;
           68|         inherit buildCommand name;
             |                ^
           69|         passAsFile = [ "buildCommand" ]

       error: cannot use enableFakechroot on Darwin
```
