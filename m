From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.torch: Fix torch
Date: Fri, 26 Jul 2024 02:13:17 +0000
Message-ID: <273536.c2251836019@nixpkgs.nixlore.dev>
In-Reply-To: <273536@nixpkgs.nixlore.dev>
References: <273536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273536#issuecomment-2251836019
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding two packages versus one package, I think the way to approach it is to check for CUDA. If the user has

```
config.cudaSupport = true;
```

then provide the GPU accelerated version, otherwise provide the CPU-only version.

We may need some documentation or a warning if `cudaSupport = false`, I think most people using `torch` expect to use a GPU, but may not realise that they have to enable CUDA in Nix globally.

A wiki is probably important, as issues like requiring `nix-gl-host` for running CUDA software installed by Nix on non-NixOS systems is surprising and not obvious. I got lucky, I stumbled across the `nixGL` webpage by chance and was able to use it to get CUDA working on the HPC.
