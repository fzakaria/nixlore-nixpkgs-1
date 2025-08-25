From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 25 Aug 2025 17:15:19 +0000
Message-ID: <413255.rc2298667718@nixpkgs.nixlore.dev>
In-Reply-To: <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2298667718
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -49,6 +120,35 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
> [...]
> +  postPatch = ''
> +    substituteInPlace ThunkLibs/GuestLibs/CMakeLists.txt ThunkLibs/HostLibs/CMakeLists.txt \
> +      --replace-fail "/usr/include/libdrm" "${devRootFS}/include/libdrm" \
> +      --replace-fail "/usr/include/wayland" "${devRootFS}/include/wayland"
> +
> +    # Add include paths for thunkgen invocation
> +    substituteInPlace ThunkLibs/HostLibs/CMakeLists.txt \
> +      --replace-fail "-- " "-- $(cat ${llvmPackages.stdenv.cc}/nix-support/libc-cflags) $(cat ${llvmPackages.stdenv.cc}/nix-support/libcxx-cxxflags) $NIX_CFLAGS_COMPILE"

This and L132 should have a ` "` at the end (space then quote) because otherwise it ends up putting the `-std=c++20` from the `CMakeLists.txt` together with the last arg

```suggestion
      --replace-fail "-- " "-- $(cat ${llvmPackages.stdenv.cc}/nix-support/libc-cflags) $(cat ${llvmPackages.stdenv.cc}/nix-support/libcxx-cxxflags) $NIX_CFLAGS_COMPILE "
```
