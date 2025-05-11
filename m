From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cuda-modules: fix and clean up multiplex builder package selection logic
Date: Sun, 11 May 2025 13:59:42 +0000
Message-ID: <405707.c2869871754@nixpkgs.nixlore.dev>
In-Reply-To: <405707@nixpkgs.nixlore.dev>
References: <405707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405707#issuecomment-2869871754
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke eval of python312Packages.jax-cuda12-pjrt and possibly others on Darwin.

Confirmed:
```
❯ nix-instantiate --arg config '{ allowUnfree = true; }' -A python312Packages.jax-cuda12-pjrt --argstr system x86_64-darwin
       error: attribute 'cudnn' missing
       at /home/someone/Sources/nixpkgs/pkgs/development/python-modules/jax-cuda12-pjrt/default.nix:104:60:
          103|     # https://jax.readthedocs.io/en/latest/installation.html#pip-installation-nvidia-gpu-cuda-installed-locally-harder
          104|     broken = !(cudaAtLeast "12.1") || !(lib.versionAtLeast cudaPackages.cudnn.version "9.1");
             |                                                            ^
          105|   };
```
Odd that this passed the [checks](https://github.com/NixOS/nixpkgs/pull/405707/checks) (CC @Infinisil if you're still working on github workflows?)
