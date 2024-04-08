From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] llvmPackages_{9,12,13,14,15,16,17,18,git}.clang: fix libLTO.dylib path
Date: Mon, 08 Apr 2024 21:05:35 +0000
Message-ID: <302481.rc1556430452@nixpkgs.nixlore.dev>
In-Reply-To: <302481.rc1556171123@nixpkgs.nixlore.dev>
References: <302481@nixpkgs.nixlore.dev> <302481.rc1556171123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302481#discussion_r1556430452
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/clang/default.nix b/pkgs/development/compilers/llvm/git/clang/default.nix
> @@ -63,6 +63,10 @@ let
>        (cd tools && ln -s ../../clang-tools-extra extra)
>      '' + lib.optionalString stdenv.hostPlatform.isMusl ''
>        sed -i -e 's/lgcc_s/lgcc_eh/' lib/Driver/ToolChains/*.cpp
> +    '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      # Make sure clang passes the correct location of libLTO to ld64
> +      substituteInPlace clang/lib/Driver/ToolChains/Darwin.cpp \
> +        --replace-fail 'StringRef P = llvm::sys::path::parent_path(D.Dir);' 'StringRef P = "${lib.getLib libllvm}";'

It’s unconditional now. I also moved it to `postPatch`. Clang 16 already correctly had it there. Now they all should.
