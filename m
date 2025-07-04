From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages: remove --replace in some non-trivial cases
Date: Fri, 04 Jul 2025 14:16:28 +0000
Message-ID: <422428.rc2185483687@nixpkgs.nixlore.dev>
In-Reply-To: <422428.patch.f5e742a9eade@nixpkgs.nixlore.dev>
References: <422428@nixpkgs.nixlore.dev> <422428.patch.f5e742a9eade@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422428#discussion_r2185483687
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oscrypto/default.nix b/pkgs/development/python-modules/oscrypto/default.nix
> @@ -35,14 +36,16 @@ buildPythonPackage rec {
> [...]
> -        --replace "get_library('crypto', 'libcrypto.dylib', '42')" "'${openssl.out}/lib/libcrypto${stdenv.hostPlatform.extensions.sharedLibrary}'" \
> -        --replace "get_library('ssl', 'libssl', '44')" "'${openssl.out}/lib/libssl${stdenv.hostPlatform.extensions.sharedLibrary}'"
> -    done
> +    substituteInPlace oscrypto/_openssl/_libcrypto_c{ffi,types}.py \
> +      --replace-fail "get_library('crypto', 'libcrypto.dylib', '42')" "'${openssl.out}/lib/libcrypto${stdenv.hostPlatform.extensions.sharedLibrary}'"
> +
> +    substituteInPlace oscrypto/_openssl/_libssl_c{ffi,types}.py \
> +      --replace-fail "get_library('ssl', 'libssl', '44')" "'${openssl.out}/lib/libssl${stdenv.hostPlatform.extensions.sharedLibrary}'"

Broke this logic into two separate `substituteInPlace` calls
