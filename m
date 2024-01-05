From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: torch cannot initialize CUDA
Date: Fri, 05 Jan 2024 18:54:30 +0000
Message-ID: <278976.c1879124606@nixpkgs.nixlore.dev>
In-Reply-To: <278976@nixpkgs.nixlore.dev>
References: <278976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278976#issuecomment-1879124606
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be indeed specific to your nixos configuration:

```console
❯ nix-shell --arg config '{ allowUnfree = true; }' -p 'python311.withPackages (ps: with ps; [torchWithCuda])' -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/26c6b9f5394b2e64649ff18394d61ce5594874e2.tar.gz 
this derivation will be built:
  /nix/store/k76amqhv18nmzacvyh7nmmp4xpfdl8cf-python3-3.11.6-env.drv
building '/nix/store/k76amqhv18nmzacvyh7nmmp4xpfdl8cf-python3-3.11.6-env.drv'...
created 541 symlinks in user environment
❯ python
Python 3.11.6 (main, Oct  2 2023, 13:45:54) [GCC 12.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import torch; torch.cuda.is_available()
True
```


Do simpler things work, like `cudaPackages.saxpy`? Anything notable in `LD_DEBUG=libs` or in the `strace`?
