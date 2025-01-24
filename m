From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 00:13:28 +0000
Message-ID: <365057.rc1927911519@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927911519
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elfutils/package.nix b/pkgs/by-name/el/elfutils/package.nix
> @@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
>      ++ lib.optionals stdenv.hostPlatform.isMusl [ ./musl-error_h.patch ]
>      # Prevent headers and binaries from colliding which results in an error.
>      # https://sourceware.org/pipermail/elfutils-devel/2024q3/007281.html
> -    ++ lib.optional (stdenv.targetPlatform.useLLVM or false) ./cxx-header-collision.patch;
> +    ++ lib.optional (stdenv.hostPlatform.cxxlib == "libcxx") ./cxx-header-collision.patch;

It looks like this was [fixed upstream with a different patch](https://sourceware.org/pipermail/elfutils-devel/2024q3/007310.html) that is present in the 0.192 version we currently package. We should be able to drop this conditional (and the corresponding `autoreconfHook` one).
