From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.nose: fix build
Date: Wed, 17 Jul 2024 15:48:34 +0000
Message-ID: <325968.c2233640949@nixpkgs.nixlore.dev>
In-Reply-To: <325968@nixpkgs.nixlore.dev>
References: <325968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325968#issuecomment-2233640949
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still facing issue on darwin-nix aarch64-darwin  reference https://github.com/NixOS/nixpkgs/issues/326151

Dependence on 

```console
… while evaluating derivation 'python3.12-powerline-2.8.3'
         whose name attribute is located at /nix/store/77ijmdbv96rhqj2sr7aq0i5q8p16ii0d-source/pkgs/stdenv/generic/make-derivation.nix:334:7

       … while evaluating attribute 'propagatedBuildInputs' of derivation 'python3.12-powerline-2.8.3'

         at /nix/store/77ijmdbv96rhqj2sr7aq0i5q8p16ii0d-source/pkgs/stdenv/generic/make-derivation.nix:388:7:

          387|       depsHostHostPropagated      = elemAt (elemAt propagatedDependencies 1) 0;
          388|       propagatedBuildInputs       = elemAt (elemAt propagatedDependencies 1) 1;
             |       ^
          389|       depsTargetTargetPropagated  = elemAt (elemAt propagatedDependencies 2) 0;

       … while evaluating derivation 'python3.12-python-hglib-2.6.2'
         whose name attribute is located at /nix/store/77ijmdbv96rhqj2sr7aq0i5q8p16ii0d-source/pkgs/stdenv/generic/make-derivation.nix:334:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'python3.12-python-hglib-2.6.2'

         at /nix/store/77ijmdbv96rhqj2sr7aq0i5q8p16ii0d-source/pkgs/stdenv/generic/make-derivation.nix:378:7:

          377|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          378|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          379|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       error: nose-1.3.7 not supported for interpreter python3.12
```
