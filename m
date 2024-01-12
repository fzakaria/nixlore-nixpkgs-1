From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages.backendStdenv.cc: gccForLibs
Date: Fri, 12 Jan 2024 09:06:49 +0000
Message-ID: <275947.rc1450093758@nixpkgs.nixlore.dev>
In-Reply-To: <275947.rc1450079595@nixpkgs.nixlore.dev>
References: <275947@nixpkgs.nixlore.dev> <275947.rc1450079595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275947#discussion_r1450093758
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

These were left after cherry picking
