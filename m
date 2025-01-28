From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems: add various has* flags useful for embedded systems
Date: Tue, 28 Jan 2025 19:14:30 +0000
Message-ID: <352629.c2619856224@nixpkgs.nixlore.dev>
In-Reply-To: <352629@nixpkgs.nixlore.dev>
References: <352629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352629#issuecomment-2619856224
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now suspect that libcxx should use `stdenv.hostPlatform.*` instead of `stdenv.targetPlatform.*`. If for example I have an x86_64-linux -> riscv32-none-elf cross package set, then take `buildPackages.libcxx`, it should be a completely normal libcxx that runs on x86_64-linux, but it will have (build, host, target) = (x86_64-linux, x86_64-linux, riscv32-none-elf), and will wrongly disable a bunch of features in libcxx.

~~I think this can also be reproduced on master, e.g. when cross compiling to WASM, so I could open a separate PR for this.~~ Nevermind only an issue in this PR, my bad.

In the meantime I will set this back to draft, it currently has merge conflicts and will need a rebase anyway.
