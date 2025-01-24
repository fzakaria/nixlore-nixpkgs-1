From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 02:39:59 +0000
Message-ID: <365057.rc1928008592@nixpkgs.nixlore.dev>
In-Reply-To: <365057.rc1927911519@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.rc1927911519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1928008592
X-GitHub-Login: RossComputerGuy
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

As stated in #370365, the patch upstream did not fix the issue as there was a miscommunication between me and one of the maintainers. We very much need this patch.
