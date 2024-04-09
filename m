From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cling: 0.9 -> 1.0
Date: Tue, 09 Apr 2024 03:35:33 +0000
Message-ID: <284865.rc1556821025@nixpkgs.nixlore.dev>
In-Reply-To: <284865.patch.1707b49cda61@nixpkgs.nixlore.dev>
References: <284865@nixpkgs.nixlore.dev> <284865.patch.1707b49cda61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284865#discussion_r1556821025
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -126,9 +120,9 @@ let
> [...]
>    # Runtime flags for the C++ standard library
>    cxxFlags = if useLLVMLibcxx then [
> -    "-I" "${lib.getDev llvmPackages_9.libcxx}/include/c++/v1"
> -    "-L" "${llvmPackages_9.libcxx}/lib"
> -    "-l" "${llvmPackages_9.libcxx}/lib/libc++.so"
> +    "-I" "${lib.getDev llvmPackages_13.libcxx}/include/c++/v1"
> +    "-L" "${llvmPackages_13.libcxx}/lib"
> +    "-l" "${llvmPackages_13.libcxx}/lib/libc++.so"

```suggestion
    "-l" "${llvmPackages_13.libcxx}/lib/libc++${stdenv.hostPlatform.extensions.sharedLibrary}"
```
