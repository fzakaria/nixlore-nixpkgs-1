From: "GasInfinity" <GasInfinity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support: cc-wrapper.sh not detecting c++ files by extension
Date: Wed, 04 Dec 2024 09:25:29 +0000
Message-ID: <357527.rc1869049523@nixpkgs.nixlore.dev>
In-Reply-To: <357527.rc1868855674@nixpkgs.nixlore.dev>
References: <357527@nixpkgs.nixlore.dev> <357527.rc1868855674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357527#discussion_r1869049523
X-GitHub-Login: GasInfinity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -56,6 +56,9 @@ while (( "$n" < "$nParams" )); do
>                  c++*) isCxx=1 ;;
>              esac
>              ;;
> +        # check common c++ file extensions
> +        # taken from clang: https://github.com/llvm/llvm-project/blob/4d6a5fc702e568b0456c4d8f9e2307eb6d81e955/clang/lib/Driver/Types.cpp#L299-L369
> +        *.C|*.H|*.cc|*.CC|*.cp|*.hh|*.ccm|*.cpp|*.CPP|*.c++|*.C++|*.cxx|*.CXX|*.hpp|*.hxx|*.c++m|*.cppm|*.cxxm) isCxx=1 ;;

Uppercase *.c and *.h are (uncommon) C++ file extensions, and clang also checks for them.
