From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.llama-cpp-python: fix linux build
Date: Tue, 28 Jan 2025 14:05:42 +0000
Message-ID: <377484.rc1932229852@nixpkgs.nixlore.dev>
In-Reply-To: <377484.rc1931724261@nixpkgs.nixlore.dev>
References: <377484@nixpkgs.nixlore.dev> <377484.rc1931724261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377484#discussion_r1932229852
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

One other idea that we may want to adopt in our toolchain is setting that `SOURCE_DATE_EPOCH` variable since, apparently, it's well known / standardized over other projects that attempt reproducible builds. I'll take a look later into both issues.
