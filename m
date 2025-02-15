From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mimalloc: Fixes and portability improvements
Date: Sat, 15 Feb 2025 14:27:01 +0000
Message-ID: <380289.rc1957127347@nixpkgs.nixlore.dev>
In-Reply-To: <380289.patch.d8e96f11bba3@nixpkgs.nixlore.dev>
References: <380289@nixpkgs.nixlore.dev> <380289.patch.d8e96f11bba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380289#discussion_r1957127347
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mimalloc/package.nix b/pkgs/by-name/mi/mimalloc/package.nix
> @@ -34,15 +35,32 @@ stdenv.mkDerivation rec {
> [...]
> +    (lib.cmakeBool "MI_LIBC_MUSL" (stdenv.hostPlatform.libc == "musl"))
> +    (lib.cmakeBool "MI_LOCAL_DYNAMIC_TLS" localDynamicTLS)
> +    (lib.cmakeBool "MI_BUILD_TESTS" finalAttrs.doCheck)
> +
> +    # MI_OPT_ARCH is inaccurate (e.g. it assumes aarch64 == armv8.1-a).
> +    # Nixpkgs's native platform configuration does a better job.
> +    (lib.cmakeBool "MI_OPT_ARCH" false)
> +  ];

Just an idea that I think might improve readability:

```suggestion
  cmakeFlags = lib.mapAttrsToList lib.cmakeBool {
    MI_INSTALL_TOPLEVEL = true;
    MI_SECURE = secureBuild;
    MI_BUILD_SHARED = !stdenv.hostPlatform.isStatic && stdenv.hostPlatform.hasSharedLibraries;
    MI_LIBC_MUSL = stdenv.hostPlatform.libc == "musl";
    MI_LOCAL_DYNAMIC_TLS = localDynamicTLS;
    MI_BUILD_TESTS = finalAttrs.doCheck;

    # MI_OPT_ARCH is inaccurate (e.g. it assumes aarch64 == armv8.1-a).
    # Nixpkgs's native platform configuration does a better job.
    MI_OPT_ARCH = false;
  };
```
