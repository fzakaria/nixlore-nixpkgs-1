From: "patryk4815" <patryk4815@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.tblgen: fix build on darwin
Date: Tue, 28 Jan 2025 03:16:13 +0000
Message-ID: <377225.rc1931465218@nixpkgs.nixlore.dev>
In-Reply-To: <377225.rc1930704334@nixpkgs.nixlore.dev>
References: <377225@nixpkgs.nixlore.dev> <377225.rc1930704334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377225#discussion_r1931465218
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
> @@ -78,27 +79,37 @@ let
> [...]
> +          )
> +        }"
> +      ]
> +      # LLDB test suite requires libc++ on darwin, but we need compile only lldb-tblgen
> +      # These flags are needed only for evaluating the CMake file.
> +      ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +        "-DLLDB_INCLUDE_TESTS=OFF"
> +        "-DLIBXML2_INCLUDE_DIR=/non-existent"

Are you sure? @emilazy commented it is not working on Darwin
