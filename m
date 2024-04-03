From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numba: unbreak cuda
Date: Wed, 03 Apr 2024 09:19:56 +0000
Message-ID: <295653.c2034016792@nixpkgs.nixlore.dev>
In-Reply-To: <295653@nixpkgs.nixlore.dev>
References: <295653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295653#issuecomment-2034016792
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge I believe this commit make `python311Packages.numba` disappear from hydra https://hydra.nixos.org/job/nixpkgs/trunk/python311Packages.numba.x86_64-linux

And in my local machine:
```
$ nix path-info nixpkgs#python311Packages.numba
...
error: Package ‘cuda_cudart-12.2.140’ in /nix/store/0hsy1ipk8a2n9baz6yj4nyd6ly94nqz5-source/pkgs/development/cuda-modules/generic-builders/manifest.nix:319 has an unfree license (‘CUDA EULA’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1
...
```

```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.23, NixOS, 24.05 (Uakari), 24.05.20240402.e976fa8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
