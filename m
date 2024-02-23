From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] sbcl: remove patches, enable checks, allow overriding
Date: Fri, 23 Feb 2024 06:38:01 +0000
Message-ID: <262107.rc1500257008@nixpkgs.nixlore.dev>
In-Reply-To: <262107.rc1500198681@nixpkgs.nixlore.dev>
References: <262107@nixpkgs.nixlore.dev> <262107.rc1500198681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262107#discussion_r1500257008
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

Hmmm, do we even test in cross-compilation anyway?
