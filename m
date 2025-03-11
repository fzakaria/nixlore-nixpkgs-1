From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add `buildArch` flag to translateLocally for controlling AVX512
Date: Tue, 11 Mar 2025 19:11:26 +0000
Message-ID: <385549.c2715442753@nixpkgs.nixlore.dev>
In-Reply-To: <385549@nixpkgs.nixlore.dev>
References: <385549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385549#issuecomment-2715442753
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So in theory you could set something like
```nix
nixpkgs.hostPlatform = { system = "x86_64-linux"; gcc.arch = "x86-64-v3"; }
```
in your config, with `stdenv.hostPlatform.avx512Support` determined by the `gcc.arch` chosen.
Then nix on your laptop will not pull the binary from the cache, when there is such a mismatch between the architectures of your laptop and what hydra built.
But in practice the hydra builders do not set `gcc.arch` manually like this (I think). And the build will use cpu auto-detection currently anyway. If we changed the build instructions to use `stdenv.hostPlatform.avx512Support` that would (probably) mean that the builds on hydra default to `no avx512 support`, because the `hostPlatform` (which for the hydra builds should be the same as `buildPlatform` / `localSystem` / whatever) is probably not specified in enough detail on the builders (and nix itself does not detect that impurely), so it will default to no cpu features at all on the builders. That would mean, that the hydra binary is without `avx512` support, and it *will* get pulled from the binary cache in your case. But if someone were to set their `hostPlatform` like in the example I gave above, I think they would not get the cached binary without `avx512` support but their nix will start building it with `avx512` support instead (because `x86-64-v3` implies `avx512`).
