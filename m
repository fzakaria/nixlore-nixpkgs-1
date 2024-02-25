From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] sbcl: remove patches, enable checks, allow overriding
Date: Sun, 25 Feb 2024 14:21:58 +0000
Message-ID: <262107.rc1501831710@nixpkgs.nixlore.dev>
In-Reply-To: <262107.rc1500198681@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev> <262107.rc1500198681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107#discussion_r1501831710
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
> @@ -78,48 +85,63 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  nativeBuildInputs = [ texinfo ];
> +  nativeBuildInputs = [
> +    texinfo
> +  ] ++ lib.optionals self.doCheck (
> +    [
> +      which
> +    ] ++ lib.optionals (builtins.elem stdenv.system strace.meta.platforms) [

Correction: are we ever going to have working SBCL cross-compilation anyway, given that the upstream level of support is «well you need to run _some_ parts of the process on the host arch and not on the build arch anyway». (My bet is not until a large — and not too likely — change upstream)
