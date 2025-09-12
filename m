From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.libc: fix infinite recursion
Date: Fri, 12 Sep 2025 07:29:57 +0000
Message-ID: <375330.rc2343268394@nixpkgs.nixlore.dev>
In-Reply-To: <375330.rc2342839594@nixpkgs.nixlore.dev>
References: <375330@nixpkgs.nixlore.dev> <375330.rc2342839594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375330#discussion_r2343268394
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/variants.nix b/pkgs/top-level/variants.nix
> @@ -39,6 +39,22 @@ self: super: {
> [...]
> +    # Bootstrap a cross stdenv using LLVM libc.
> +    # This is currently not possible when compiling natively,
> +    # so we don't need to check hostPlatform != buildPlatform.
> +    crossSystem = stdenv.hostPlatform // {
> +      config = lib.systems.parse.tripleFromSystem (makeLLVMParsedPlatform stdenv.hostPlatform.parsed);
> +      libc = "llvm";
> +    };
> +  };

Yeah, I think I have given my opinion on this topic elsewhere enough.
