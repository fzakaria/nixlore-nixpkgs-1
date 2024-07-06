From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 05:41:43 +0000
Message-ID: <307880.rc1667273592@nixpkgs.nixlore.dev>
In-Reply-To: <307880.rc1667253092@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.rc1667253092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667273592
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -0,0 +1,184 @@
> [...]
> +    ./0004-Use-std-atomics-and-std-mutex.patch
> +    # ld64 assumes the default libLTO.dylib can be found relative to its bindir, which is
> +    # not the case in nixpkgs. Override it to default to `stdenv.cc`’s libLTO.dylib.
> +    ./0005-Support-LTO-in-nixpkgs.patch
> +    # Add implementation of missing function required for code directory support.
> +    ./0006-Add-libcd_is_blob_a_linker_signature-implementation.patch
> +    # Add OpenSSL implementation of CoreCrypto digest functions
> +    ./0007-Add-OpenSSL-based-CoreCrypto-digest-functions.patch

I opted to use OpenSSL on both Darwin and Linux for the same reason as the std::atomics change. I’d rather not depend on private APIs if possible.
