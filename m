From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libunwind: condition doFakeLibgcc on !stdenv.hostPlatform.isStatic
Date: Mon, 16 Jun 2025 21:12:12 +0000
Message-ID: <417354.rc2150897655@nixpkgs.nixlore.dev>
In-Reply-To: <417354.rc2150867523@nixpkgs.nixlore.dev>
References: <417354@nixpkgs.nixlore.dev> <417354.rc2150867523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417354#discussion_r2150897655
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libunwind/default.nix b/pkgs/development/compilers/llvm/common/libunwind/default.nix
> @@ -12,7 +12,7 @@
>    python3,
>    libcxx,
>    enableShared ? !stdenv.hostPlatform.isStatic,
> -  doFakeLibgcc ? stdenv.hostPlatform.useLLVM,
> +  doFakeLibgcc ? stdenv.hostPlatform.useLLVM && !stdenv.hostPlatform.isStatic,

It's more complicated than this because:
1. I don't think we should be making libgcc available if we're stdenv.hostPlatform.useLLVM and it's static. (At least, if we do, I'm unaware of a use case, because this never worked before, so I'm unaware of an obvious test case for this)
2. `libgcc_s` is the shared version, I think the static version is a combination of `libgcc.a` and `libgcc_eh.a`, or something like this.

See for example: https://github.com/NixOS/nixpkgs/issues/177129

One possibility here is to provide a libgcc_eh.a in this case, which I think would provide a workaround the above bug. One way to provide `libgcc_eh.a` is just to do `touch libgcc_eh.a`, which provides a valid empty ar file. I believe there is nothing provided by libgcc_eh which isn't provided by libunwind in nixpkgs' typical scenarios with `useLLVM && isStatic`.

IIUC, the problem is rooted in GCC providing different libraries depending on whether it was compiled with --enable-shared, and `clang` doesn't know about this (or at least didn't, last time I checked), so it always requests libgcc_eh even though sometimes it doesn't exist. I'm currently thinking there must be another workaround for this somewhere because it has been a while since I hit it.

So, I might propose to touch libgcc_eh in this case, and mark this as fixing #177129 too. Thoughts?
