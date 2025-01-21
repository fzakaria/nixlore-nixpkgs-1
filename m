From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.jax: 0.4.38 -> 0.5.0
Date: Tue, 21 Jan 2025 04:08:47 +0000
Message-ID: <374810.c2603616482@nixpkgs.nixlore.dev>
In-Reply-To: <374810@nixpkgs.nixlore.dev>
References: <374810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374810#issuecomment-2603616482
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've also noticed that Jax test suite hogs a lot of memory (apparently my Linux builder with 20gb RAM is not enough) and swaps until it times out. I see this with the older version too.

I am also running into this (building with `cudaSupport`). I found lowering the amount of parallelism (e.g. `--cores 1`) and building from a linux virtual terminal (!!) helps reduce the memory load. I found it particularly useful to enable [earlyoom](https://github.com/rfjakob/earlyoom) as my desktop completely freezes under memory pressure. See [discourse](https://discourse.nixos.org/t/nix-builds-freeze-on-desktop-with-nvidia-gpu/59036), my [nixos-config](https://github.com/stephen-huan/nixos-config/blob/aa7b56d0be4984e090d30c7e3f0a407aba239bb4/nixos/tetuya/oom.nix).

Although in my case, since the tests run on cpu anyways (https://github.com/NixOS/nixpkgs/pull/256230) there isn't much of a point so I just `doCheck = false`.
