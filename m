From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prusa-slicer: mark broken for Darwin
Date: Thu, 25 Jan 2024 04:31:14 +0000
Message-ID: <283524.rc1465828416@nixpkgs.nixlore.dev>
In-Reply-To: <283524.patch.3bc1d27aa3f5@nixpkgs.nixlore.dev>
References: <283524@nixpkgs.nixlore.dev> <283524.patch.3bc1d27aa3f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283524#discussion_r1465828416
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
> @@ -192,5 +192,9 @@ stdenv.mkDerivation (finalAttrs: {
>      maintainers = with maintainers; [ moredread tweber tmarkus ];
>    } // lib.optionalAttrs (stdenv.isDarwin) {
>      mainProgram = "PrusaSlicer";
> +    # Reported on 2024-01-21
> +    # Error: binary_function can't be found

If there is no upstream fix for the deprecated `std::binary_function`, downgrading Clang might help. This is typically done with

```nix
  prusa-slicer = darwin.apple_sdk_11_0.callPackage ../applications/misc/prusa-slicer {
    stdenv = if stdenv.isDarwin then overrideLibcxx darwin.apple_sdk_11_0.llvmPackages_14.stdenv else stdenv;
  };
```

Didn't test whether this improves the situation.
