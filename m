From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opensubdiv: Get building for windows
Date: Fri, 23 Feb 2024 06:55:05 +0000
Message-ID: <290096.rc1500266280@nixpkgs.nixlore.dev>
In-Reply-To: <290096@nixpkgs.nixlore.dev>
References: <290096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290096#discussion_r1500266280
X-GitHub-Login: Mindavi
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

Maybe the previous person meant `isUnix && ! isDarwin` here.
