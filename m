From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.glymur: 0.12.5 -> 0.13.2, unbreak, refactor
Date: Wed, 08 May 2024 16:54:37 +0000
Message-ID: <309998.rc1594337030@nixpkgs.nixlore.dev>
In-Reply-To: <309998.rc1594264070@nixpkgs.nixlore.dev>
References: <309998@nixpkgs.nixlore.dev> <309998.rc1594264070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309998#discussion_r1594337030
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glymur/default.nix b/pkgs/development/python-modules/glymur/default.nix
> @@ -13,54 +16,60 @@
> [...]
>  
> -  nativeBuildInputs = [
> +  patches = [
> +    (substituteAll {
> +      src = ./set-lib-paths.patch;
> +      openjp2_lib = "${lib.getLib openjpeg}/lib/libopenjp2${stdenv.hostPlatform.extensions.sharedLibrary}";
> +      tiff_lib = "${lib.getLib libtiff}/lib/libtiff${stdenv.hostPlatform.extensions.sharedLibrary}";
> +      c_lib = "${lib.getLib glibc}/lib/libc${stdenv.hostPlatform.extensions.sharedLibrary}${lib.optionalString stdenv.isLinux ".6"}";

Pushed a commit that should disable the tests that use libc when building on darwin
