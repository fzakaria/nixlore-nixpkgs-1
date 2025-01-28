From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.llama-cpp-python: fix linux build
Date: Tue, 28 Jan 2025 14:04:15 +0000
Message-ID: <377484.rc1932227287@nixpkgs.nixlore.dev>
In-Reply-To: <377484.rc1931724261@nixpkgs.nixlore.dev>
References: <377484@nixpkgs.nixlore.dev> <377484.rc1931724261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377484#discussion_r1932227287
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
> @@ -49,7 +49,8 @@ buildPythonPackage rec {
>  
>    dontUseCmakeConfigure = true;
>    SKBUILD_CMAKE_ARGS = lib.strings.concatStringsSep ";" (
> -    lib.optionals cudaSupport [
> +    [ "-DGGML_NATIVE=off" ]

btw I think this issue may have exposed the problem in `cc-wrapper` where we filter out `-mcpu=native` but not anything with features (set with `+(no)<...>`). It may be one source of irreproducibility, since apparently `clang` swallows these modified feature flags (and probably produces optimized binaries).
