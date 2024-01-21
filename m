From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `jaxlibWithCuda` on 23.11 does not use CUDA
Date: Sun, 21 Jan 2024 07:07:02 +0000
Message-ID: <282184.c1902537213@nixpkgs.nixlore.dev>
In-Reply-To: <282184@nixpkgs.nixlore.dev>
References: <282184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282184#issuecomment-1902537213
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried [f195a5e7fad77b5128ebfaba0a6112cd9ddca0d2](https://github.com/NixOS/nixpkgs/commit/f195a5e7fad77b5128ebfaba0a6112cd9ddca0d2) from about 3 months ago. Got different behavior:

```console
Python 3.10.12 (main, Jun  6 2023, 22:43:10) [GCC 12.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import jax
>>> jax.devices()
WARNING: All log messages before absl::InitializeLog() is called are written to STDERR
I0000 00:00:1705820658.921836 1555874 tfrt_cpu_pjrt_client.cc:349] TfrtCpuClient created.
No GPU/TPU found, falling back to CPU. (Set TF_CPP_MIN_LOG_LEVEL=0 and rerun for more info.)
[CpuDevice(id=0)]
>>>
I0000 00:00:1705820728.067464 1555874 tfrt_cpu_pjrt_client.cc:352] TfrtCpuClient destroyed.
```

An older version https://github.com/NixOS/nixpkgs/commit/083e133f671a9b001fd04e0c25b8621df829acfa has similar issue:

```console
Python 3.10.12 (main, Jun  6 2023, 22:43:10) [GCC 12.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import jax
>>> jax.devices()
No GPU/TPU found, falling back to CPU. (Set TF_CPP_MIN_LOG_LEVEL=0 and rerun for more info.)
[CpuDevice(id=0)]
```
