From: "guitargeek" <guitargeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] root: enable `clad` for automatic differentiation and clean CMake flags
Date: Thu, 02 May 2024 21:52:10 +0000
Message-ID: <308497.rc1588461160@nixpkgs.nixlore.dev>
In-Reply-To: <308497.rc1588092463@nixpkgs.nixlore.dev>
References: <308497@nixpkgs.nixlore.dev> <308497.rc1588092463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308497#discussion_r1588461160
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
> @@ -193,8 +171,14 @@ stdenv.mkDerivation rec {
>      # fatal error: module map file '/nix/store/<hash>-Libsystem-osx-10.12.6/include/module.modulemap' not found
>      # fatal error: could not build module '_Builtin_intrinsics'
>      "-Druntime_cxxmodules=OFF"
> +
> +    # clad fails to build on Darwin
> +    "-Dclad=OFF"

Thanks for the suggestion!
