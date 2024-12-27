From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 27 Dec 2024 15:49:35 +0000
Message-ID: <365057.c2563820385@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2563820385
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another note is we'll likely have to change `toolchain == "llvm"` to `toolchain == "llvm" && !isDarwin` since things differ enough to warrant it.

Again, there shouldn’t be any conditions on `toolchain == "llvm"` at all if we’re splitting `toolchain` up into multiple variables. The ways in which Darwin differs should be reflected in other variables like `linker`. If we just want to move away from booleans, then we could perhaps make `toolchain` an enum without introducing the new variables which will only cause correctness issues and confusion if `toolchain` is still the ultimate source of truth.
