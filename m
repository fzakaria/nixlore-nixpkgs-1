From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support: cc-wrapper.sh not detecting c++ files by extension
Date: Fri, 22 Nov 2024 12:39:08 +0000
Message-ID: <357527.rc1853853335@nixpkgs.nixlore.dev>
In-Reply-To: <357527.rc1853433750@nixpkgs.nixlore.dev>
References: <357527@nixpkgs.nixlore.dev> <357527.rc1853433750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357527#discussion_r1853853335
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
> @@ -56,6 +56,8 @@ while (( "$n" < "$nParams" )); do
>                  c++*) isCxx=1 ;;
>              esac
>              ;;
> +        # check common c++ file extensions
> +        *.C|*.H|*.cc|*.CC|*.cp|*.hh|*.ccm|*.cpp|*.CPP|*.c++|*.C++|*.cxx|*.CXX|*.hpp|*.hxx|*.c++m|*.cppm|*.cxxm) isCxx=1 ;;

> Edit: What should be done instead of `isCxx`? From what I've seen, it should behave like `-xc++` which is what clang does.

you're right. I thought `isCxx` was adding `-lc++` but it isn't.
