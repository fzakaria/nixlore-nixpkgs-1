From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages.backendStdenv.cc: gccForLibs
Date: Fri, 12 Jan 2024 17:51:00 +0000
Message-ID: <275947.rc1450756592@nixpkgs.nixlore.dev>
In-Reply-To: <275947.rc1450079595@nixpkgs.nixlore.dev>
References: <275947@nixpkgs.nixlore.dev> <275947.rc1450079595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275947#discussion_r1450756592
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -436,6 +458,13 @@ stdenv.mkDerivation {
> [...]
>      ''
> +    # The above "fix" may be incorrect; gcc.cc.lib doesn't contain a
> +    # `target-triple` dir but the correct fix may be to just remove the above?
> +    #
> +    # For clang it's not necessary (see `--gcc-toolchain` below) and for other
> +    # situations adding in the above will bring in lots of other gcc libraries
> +    # (i.e. sanitizer libraries, `libatomic`, `libquadmath`) besides just
> +    # `libstdc++`; this may actually break clang.

@rrbutani why did you find it necessary to comment out https://github.com/NixOS/nixpkgs/commit/dc6a8f9f7912363577e11520bafa040c0db14359#diff-ad7b67d4a92a2db43281c9c45aa74c32341a554fbca0b6b25be593f4648abb5eR330?

I kept things as they were after @danielfullmer's PR
