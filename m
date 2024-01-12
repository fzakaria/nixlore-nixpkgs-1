From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages.backendStdenv.cc: gccForLibs
Date: Fri, 12 Jan 2024 08:56:02 +0000
Message-ID: <275947.rc1450079595@nixpkgs.nixlore.dev>
In-Reply-To: <275947.patch.8eda4c36a50d@nixpkgs.nixlore.dev>
References: <275947@nixpkgs.nixlore.dev> <275947.patch.8eda4c36a50d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275947#discussion_r1450079595
X-GitHub-Login: ConnorBaker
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

Which above fix is this referring to? The other edit you made in the file is almost 200 lines earlier. If it's referring to that, can we move the comment there? This block seems out of place.
