From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] corretto: fix Darwin build
Date: Wed, 06 Mar 2024 23:27:24 +0000
Message-ID: <290808.c1982029656@nixpkgs.nixlore.dev>
In-Reply-To: <290808@nixpkgs.nixlore.dev>
References: <290808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290808#issuecomment-1982029656
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pcasaretto It looks like that ptrauth is baked into llvm but it is not yet upstreamed: https://github.com/NixOS/nixpkgs/pull/188322#issuecomment-1238528955 and here is the big pull request which might soon land: https://github.com/llvm/llvm-project/pull/65996

As a result, it is currently not possible to create an aarch64-darwin source build because we need to wait until the pr lands in llvm and then in nixpkgs.

I was once in the same situation as you were and I admire your persistence and commitment to get this source build working. However, I want to raise the question if it  does not make more sense to just provide binary builds on darwin because
- building projects which rely on Xcode is flaky and difficult to maintain
- building on aarch64 directly is not recommended by the [upstream docs](https://github.com/corretto/corretto-11/blob/develop/doc/building.md#building-on-armaarch64)

Finally, I don't want to discourage you completely and therfore you could try building it for x86_64-darwin on an aarch64 machine with `nix-build -A corretto11 --system x86_64-darwin`.
