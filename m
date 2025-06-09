From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 09 Jun 2025 13:05:13 +0000
Message-ID: <413255.rc2135686884@nixpkgs.nixlore.dev>
In-Reply-To: <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2135686884
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -49,6 +125,16 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
> [...]
> +  postPatch = ''
> +    substituteInPlace ThunkLibs/GuestLibs/CMakeLists.txt ThunkLibs/HostLibs/CMakeLists.txt \
> +      --replace-fail "/usr/include/libdrm" "${devRootFS}/include/libdrm" \
> +      --replace-fail "/usr/include/wayland" "${devRootFS}/include/wayland"
> +
> +    # Add include paths for thunkgen invocation
> +    substituteInPlace ThunkLibs/HostLibs/CMakeLists.txt \
> +      --replace-fail "-- " "-- $(cat ${llvmPackages.stdenv.cc}/nix-support/libc-cflags) $(cat ${llvmPackages.stdenv.cc}/nix-support/libcxx-cxxflags) $NIX_CFLAGS_COMPILE"

If I move from stdenvGcc13 to stdenv(Gcc14), this fails to find C++ headers (which are located e.g. in `5nyv2zzsm5ckfrxji7jgmhf5nb31snwq-x86_64-unknown-linux-gnu-gcc-13.3.0/include/c++/13.3.0/type_traits`). Any advice how I can retrieve that path symbolically? I tried using `gcc-unwrapped`, but that is somehow not recognized within the `llvmPackages` context.
