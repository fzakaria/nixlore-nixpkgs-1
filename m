From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: fix building with llvm
Date: Thu, 01 Aug 2024 23:12:37 +0000
Message-ID: <329817.r2214202805@nixpkgs.nixlore.dev>
In-Reply-To: <329817@nixpkgs.nixlore.dev>
References: <329817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329817#pullrequestreview-2214202805
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

If I'm being honest, I don't fully understand why this fix has the desired impact on linking, but I confirmed the fix works by building `pkgsLLVM.busybox` on `x86_64-linux`.

I don't need someone to explain this, but I was curious and this is how far I got in digging.
I do see that `clangNoLibcxx` is an alias for `clangWithLibcAndBasicRt` (bit confusing, one having "noLibcxx" in the name and the other having "WithLibc" in its name), and I think I gather that `clangWithLibcAndBasicRt` avoids either a linker flag telling the linker to use `libunwind` and/or avoids adding the location of the shared library for `libunwind` to the linker path.

Reviewed-by: mattpolzin <mattpolzin@users.noreply.github.com>
