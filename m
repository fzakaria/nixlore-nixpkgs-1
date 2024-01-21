From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Sun, 21 Jan 2024 17:39:32 +0000
Message-ID: <282184.c1902705920@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1902705920
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also confirmed that https://github.com/NixOS/nixpkgs/commit/58538146ed1288a96a0b90ab91528c6229819721 can reproduce the probem:

```console
Python 3.11.5 (main, Aug 24 2023, 12:23:19) [GCC 12.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import jax
>>> jax.devices()
An NVIDIA GPU may be present on this machine, but a CUDA-enabled jaxlib is not installed. Falling back to cpu.
[CpuDevice(id=0)]
```

Similarly, https://github.com/NixOS/nixpkgs/commit/f697235162fd6a63de10fa440d5a53b75b2bdb07 from 2023-12-01 can reproduce the issue:

```console
Python 3.11.6 (main, Oct  2 2023, 13:45:54) [GCC 12.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import jax
>>> jax.devices()
An NVIDIA GPU may be present on this machine, but a CUDA-enabled jaxlib is not installed. Falling back to cpu.
[CpuDevice(id=0)]
```
