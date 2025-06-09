From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Mon, 09 Jun 2025 13:30:40 +0000
Message-ID: <413255.rc2135729997@nixpkgs.nixlore.dev>
In-Reply-To: <413255.rc2135686884@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.rc2135686884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2135729997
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

Actually turns out the HostLibs build is fine and it was the GuestLibs that were failing. I'm added the aarch64 libstdc++ header paths to the latter and it seems to compile fine (presumably it's the same set of headers as in pkgsCross.gnu64/32 anyway).
