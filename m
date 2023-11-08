From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: fix build Darwin builds on staging-next
Date: Wed, 08 Nov 2023 05:56:45 +0000
Message-ID: <265935.rc1386029992@nixpkgs.nixlore.dev>
In-Reply-To: <265935.patch.4a29ffd70a1f@nixpkgs.nixlore.dev>
References: <265935@nixpkgs.nixlore.dev> <265935.patch.4a29ffd70a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265935#discussion_r1386029992
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -284,6 +298,11 @@ in
>    })
>  ]
>  
> +# The clang-based assembler used in darwin.cctools-llvm (LLVM >11) does not support piping input.
> +# Fortunately, it does not exhibit the problem GCC has with the cctools assembler.
> +# This patch can be dropped should darwin.cctools-llvm ever implement support.
> +++ optional (!atLeast7 && hostPlatform.isDarwin && lib.versionAtLeast (lib.getVersion stdenv.cc) "12") ./4.9/darwin-clang-as.patch
> +

The changes to `gcc/patches/default.nix` and the patches themselves look okay; if you apply the two minor changes I suggested above and put them in a separate PR targeted to `master` I will approve+merge it.  Then we can focus on the stuff in `default.nix`.
