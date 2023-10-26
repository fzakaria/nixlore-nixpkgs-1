From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/parse.nix: add removeAbiSuffix, use it
Date: Thu, 26 Oct 2023 05:37:37 +0000
Message-ID: <262838.c1780446369@nixpkgs.nixlore.dev>
In-Reply-To: <262838@nixpkgs.nixlore.dev>
References: <262838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262838#issuecomment-1780446369
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://reviews.llvm.org/D125412

This is so totally frustrating.

`gnu-config` had support for this [*six years ago*](https://wiki-archive.linaro.org/Platform/arm64-ilp32) and calls it `aarch64-*-*_ilp32`.  Support was merged to GCC and binutils; the Linux patches to add the ABI did not get merged but Debian was shipping them for a while.

So when LLVM decides to add support in 2022 do they use the same triple?  Noooo, they have to do their own thing apparently.  So they call it `arm64_32-*-*`.  Which is really bonkers because it isn't a different CPU or even a different *mode* on a CPU.  It's just an ABI change.
