From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klee: make llvmPackages and uclibc overridable
Date: Sun, 16 Jun 2024 05:56:12 +0000
Message-ID: <304204.rc1641620945@nixpkgs.nixlore.dev>
In-Reply-To: <304204.patch.bc9fffbb3b62@nixpkgs.nixlore.dev>
References: <304204@nixpkgs.nixlore.dev> <304204.patch.bc9fffbb3b62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304204#discussion_r1641620945
X-GitHub-Login: RossComputerGuy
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

Why not use an `assert` instead of making an entirely new variable?
