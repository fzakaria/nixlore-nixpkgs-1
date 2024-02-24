From: "expenses" <expenses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opensubdiv: Get building for windows
Date: Sat, 24 Feb 2024 00:51:00 +0000
Message-ID: <290096.rc1501297266@nixpkgs.nixlore.dev>
In-Reply-To: <290096.rc1500266280@nixpkgs.nixlore.dev>
References: <290096@nixpkgs.nixlore.dev> <290096.rc1500266280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290096#discussion_r1501297266
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opensubdiv/default.nix b/pkgs/development/libraries/opensubdiv/default.nix
> @@ -58,10 +60,11 @@ stdenv.mkDerivation rec {
> [...]
>        "-DNO_REGRESSION=1"
>        "-DNO_EXAMPLES=1"
> +      "-DNO_DX=1"
>        (lib.cmakeBool "NO_METAL" (!stdenv.isDarwin))
>        (lib.cmakeBool "NO_OPENCL" (!openclSupport))
>        (lib.cmakeBool "NO_CUDA" (!cudaSupport))
> -    ] ++ lib.optionals (!stdenv.isDarwin) [
> +    ] ++ lib.optionals stdenv.isLinux [

Done
