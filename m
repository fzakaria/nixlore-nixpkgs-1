From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: fix build Darwin builds on staging-next
Date: Wed, 08 Nov 2023 06:57:56 +0000
Message-ID: <265935.rc1386093774@nixpkgs.nixlore.dev>
In-Reply-To: <265935.rc1386029992@nixpkgs.nixlore.dev>
References: <265935@nixpkgs.nixlore.dev> <265935.rc1386029992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265935#discussion_r1386093774
X-GitHub-Login: reckenrode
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

Which ones am I splitting off? If I can drop adb07a447b76325a54ee289fe181af91a64e6e04, then the only commit that doesn’t apply patches is f1f4d827cdbaae8bf7f5d1e8e8271c4adefe91b4. Wouldn’t it make more sense to split that one off and retarget this PR to master?
