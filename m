From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klee: make llvmPackages and uclibc overridable
Date: Tue, 18 Jun 2024 06:14:29 +0000
Message-ID: <304204.rc1643871059@nixpkgs.nixlore.dev>
In-Reply-To: <304204.rc1641620945@nixpkgs.nixlore.dev>
References: <304204@nixpkgs.nixlore.dev> <304204.rc1641620945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304204#discussion_r1643871059
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
> @@ -30,19 +29,43 @@
> [...]
> +
> +# Extra klee-uclibc config for the default klee-uclibc.
>  , extraKleeuClibcConfig ? {}
>  }:
>  
>  let
> +  # The chosen version of LLVM.
> +  chosenLLVMPackages = let

`error: assertion '((versionAtLeast llvmVersion "11") && (versionOlder llvmVersion "17"))' failed` - actually a nice error :-)
