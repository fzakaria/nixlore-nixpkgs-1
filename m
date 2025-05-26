From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.34.08 -> 6.36.00
Date: Mon, 26 May 2025 07:57:43 +0000
Message-ID: <390706.rc2106777384@nixpkgs.nixlore.dev>
In-Reply-To: <390706.rc2106369545@nixpkgs.nixlore.dev>
References: <390706@nixpkgs.nixlore.dev> <390706.rc2106369545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390706#discussion_r2106777384
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/root/clang-root.nix b/pkgs/by-name/ro/root/clang-root.nix
> @@ -0,0 +1,54 @@
> [...]
> +      "-DC_INCLUDE_DIRS=${lib.getDev stdenv.cc.libc}/include"
> +      "-DLLVM_INCLUDE_TESTS=OFF"
> +      "-DLLVM_LINK_LLVM_DYLIB=OFF"
> +      "-DLLVM_MAIN_SRC_DIR=${llvm_18.src}"
> +    ]
> +    ++ lib.optional (
> +      (!stdenv.hostPlatform.isDarwin) && (stdenv.cc.libc != null)
> +    ) "-DC_INCLUDE_DIRS=${lib.getDev stdenv.cc.libc}/include";

Thanks! I have updated the PR. Sorry, I don't have a macOS machine to test right now, so I really appreciate your input here!
