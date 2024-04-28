From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Sun, 28 Apr 2024 09:37:35 +0000
Message-ID: <307184.rc1582071384@nixpkgs.nixlore.dev>
In-Reply-To: <307184.rc1581921835@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev> <307184.rc1581921835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#discussion_r1582071384
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
> @@ -46,6 +46,17 @@ in stdenv.mkDerivation {
> [...]
> +      $CXX ${./cxx-main.cc} -c -o cxx-main.o
> +      $CC cxx-main.o -lc++ -o cxx-main
> +      $CC cxx-main.o -l:libc++.a -o cxx-main-static
> +      ${emulator} ./cxx-main
> +      ${emulator} ./cxx-main-static
> +      rm cxx-main{,-static,.o}
> +    ''}
> +

I think I've accounted for these two comments now, thank you (please shout if I seem to have missed anything).
