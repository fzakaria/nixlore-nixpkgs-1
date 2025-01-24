From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Fri, 24 Jan 2025 02:12:47 +0000
Message-ID: <365057.rc1927991282@nixpkgs.nixlore.dev>
In-Reply-To: <365057.r2571279521@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev> <365057.r2571279521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#discussion_r1927991282
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9028,7 +9030,13 @@ with pkgs;
> [...]
> -    lib.optionalAttrs (stdenv.targetPlatform.isMinGW && !(stdenv.targetPlatform.useLLVM or false)) {
> +    lib.optionalAttrs (
> +      stdenv.targetPlatform.isMinGW
> +      && !(stdenv.targetPlatform.cc == "clang"
> +        && stdenv.targetPlatform.cxxlib == "libcxx"
> +        && stdenv.targetPlatform.rtlib == "compiler-rt"
> +        && stdenv.targetPlatform.unwinderlib == "libunwind")
> +    ) {

@Ericson2314 Any idea what’s going on here and what the correct check is?
