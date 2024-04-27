From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_*.libcxx: include libcxxabi within libcxx
Date: Sat, 27 Apr 2024 23:12:53 +0000
Message-ID: <307184.rc1581921835@nixpkgs.nixlore.dev>
In-Reply-To: <307184.patch.767598a9fef9@nixpkgs.nixlore.dev>
References: <307184@nixpkgs.nixlore.dev> <307184.patch.767598a9fef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307184#discussion_r1581921835
X-GitHub-Login: ghost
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

this test fails `nix-build -A tests.cc-wrapper` because it tries to run on vanilla llvm[12-18] and this change only modifies a subset of the llvm16+ packages. eg: [x64 linux log](https://logs.ofborg.org/?key=nixos/nixpkgs.307184&attempt_id=3c8bc967-ab1e-4ecf-97ff-26639da7d5ab)

(note aarch64-linux will also fail due to #285016)
