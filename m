From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: improve gcc compatibility
Date: Mon, 29 Jul 2024 09:33:21 +0000
Message-ID: <330316.rc1694907804@nixpkgs.nixlore.dev>
In-Reply-To: <330316.rc1694053668@nixpkgs.nixlore.dev>
References: <330316@nixpkgs.nixlore.dev> <330316.rc1694053668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330316#discussion_r1694907804
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -157,6 +158,11 @@ stdenv.mkDerivation (rec {
>          end
>      MRI
>      fi
> +  ''
> +  + lib.optionalString doFakeLibstdcxx ''
> +    ln -s $out/lib/libc++.so $out/lib/libstdc++.so

i think you could get around this perhaps by adding a flag when building clang using `-DCLANG_DEFAULT_CXX_STDLIB=libc++` for `pkgsLLVM` so `clang -lstdc++` will get translated to `clang -lc++`. this is the default on darwin but not on linux.
