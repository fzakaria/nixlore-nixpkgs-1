From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] llvmPackages_{12,13,14,15,16,17,git}.{libcxx,libcxxabi}: merge libcxxabi into libcxx
Date: Sun, 10 Mar 2024 22:02:59 +0000
Message-ID: <292043.rc1518993045@nixpkgs.nixlore.dev>
In-Reply-To: <292043.patch.395f498255fc@nixpkgs.nixlore.dev>
References: <292043@nixpkgs.nixlore.dev> <292043.patch.395f498255fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292043#discussion_r1518993045
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/libcxx/default.nix b/pkgs/development/compilers/llvm/15/libcxx/default.nix
> @@ -1,128 +1,133 @@
> [...]
> +  cxxabiCMakeFlags = lib.optionals (useLLVM && !stdenv.hostPlatform.isWasm) [
> +    "-DLIBCXXABI_USE_LLVM_UNWINDER=ON"
> +  ] ++ lib.optionals stdenv.hostPlatform.isWasm [
> +    "-DLIBCXXABI_ENABLE_THREADS=OFF"
> +    "-DLIBCXXABI_ENABLE_EXCEPTIONS=OFF"
> +  ] ++ lib.optionals (!enableShared) [
> +    "-DLIBCXXABI_ENABLE_SHARED=OFF"
> +  ];

not a concern for this PR, but seems like llvm could use some refactoring to consolidate a lot of this cmake flags logic.
