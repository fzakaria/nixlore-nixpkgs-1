From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] limine: reformat, update, build single arch
Date: Mon, 23 Sep 2024 15:32:50 +0000
Message-ID: <341087.c2368656381@nixpkgs.nixlore.dev>
In-Reply-To: <341087@nixpkgs.nixlore.dev>
References: <341087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341087#issuecomment-2368656381
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try planting `set -x` here https://github.com/osdev0/freestanding-toolchain/blob/trunk/freestanding-toolchain#L50-L68 by generating a patch from the src tarball, it should contain freestanding-toolchain. this thing tests the toolchain if found and if it fails then it looks for gcc.

also, freestanding-toolchain output might be redirected to a file `toolchain-files/bios-i686-toolchain.mk` so `nix develop` + genericBuild will be useful

you can also try forcing llvm with `TOOLCHAIN_FOR_TARGET=llvm`
