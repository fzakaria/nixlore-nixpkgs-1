From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Sat, 27 Apr 2024 22:53:16 +0000
Message-ID: <307184.rc1581919771@nixpkgs.nixlore.dev>
In-Reply-To: <307184.patch.767598a9fef9@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev> <307184.patch.767598a9fef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#discussion_r1581919771
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libcxx/default.nix b/pkgs/development/compilers/llvm/common/libcxx/default.nix
> @@ -63,6 +63,8 @@ let
>      "-DLIBCXXABI_ENABLE_EXCEPTIONS=OFF"
>    ] ++ lib.optionals (!enableShared) [
>      "-DLIBCXXABI_ENABLE_SHARED=OFF"
> +  ] ++ lib.optionals stdenv.hostPlatform.isStatic [
> +    "-DLIBCXX_STATICALLY_LINK_ABI_IN_STATIC_LIBRARY=On"

What do you think about _not_ gating this on `hostPlatform.isStatic`?

I know using `cc` from `!isStatic` stdenvs for static linking isn't a supported configuration but I think this still ends up happening for some out-of-nixpkgs use cases (i.e. `devShell`s) and we _do_ provide `libc++.a` even when `!hostPlatform.isStatic`...
