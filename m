From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c3c: 0.6.6 -> 0.7.0
Date: Sun, 06 Apr 2025 20:56:23 +0000
Message-ID: <394608.rc2030269043@nixpkgs.nixlore.dev>
In-Reply-To: <394608.patch.510482fff015@nixpkgs.nixlore.dev>
References: <394608@nixpkgs.nixlore.dev> <394608.patch.510482fff015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394608#discussion_r2030269043
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c3/c3c/package.nix b/pkgs/by-name/c3/c3c/package.nix
> @@ -1,61 +1,75 @@
> [...]
> +    "-DLLVM_CRT_LIBRARY_DIR=${llvmPackages.compiler-rt}/lib/darwin"
> +  ];
>  
> -  buildInputs = [
> +  nativeBuildInputs = [
> +    cmake
>      llvmPackages.llvm
>      llvmPackages.lld

Fairly certain some of these must go in buildInputs, actually. `nativeBuildInputs` is only for build tools

```
/build/source/wrapper/src/wrapper.cpp:11:10: fatal error: 'lld/Common/CommonLinkerContext.h' file not found
   11 | #include "lld/Common/CommonLinkerContext.h"
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
