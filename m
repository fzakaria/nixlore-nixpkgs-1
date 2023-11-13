From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amd-libflame: fix various build errors
Date: Mon, 13 Nov 2023 22:43:02 +0000
Message-ID: <267237.rc1391781865@nixpkgs.nixlore.dev>
In-Reply-To: <267237.patch.656bfceca301@nixpkgs.nixlore.dev>
References: <267237@nixpkgs.nixlore.dev> <267237.patch.656bfceca301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267237#discussion_r1391781865
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/amd-libflame/default.nix b/pkgs/development/libraries/science/math/amd-libflame/default.nix
> @@ -37,15 +37,15 @@ stdenv.mkDerivation rec {
>    buildInputs = [ amd-blis aocl-utils ];
>  
>    cmakeFlags = [
> -    "-DLIBAOCLUTILS_LIBRARY_PATH=${lib.getLib aocl-utils}/lib"
> +    "-DLIBAOCLUTILS_LIBRARY_PATH=${lib.getLib aocl-utils}/lib/libaoclutils.so"

```suggestion
    "-DLIBAOCLUTILS_LIBRARY_PATH=${lib.getLib aocl-utils}/lib/libaoclutils${stdenv.hostPlatform.extensions.sharedLibrary}"
```

I am actually surprised that it kept going with the build.
