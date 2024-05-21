From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] klee: make llvmPackages and uclibc overridable
Date: Tue, 21 May 2024 04:00:29 +0000
Message-ID: <304204.rc1607578936@nixpkgs.nixlore.dev>
In-Reply-To: <304204.rc1607294375@nixpkgs.nixlore.dev>
References: <304204@nixpkgs.nixlore.dev> <304204.rc1607294375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304204#discussion_r1607578936
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
> @@ -14,6 +12,27 @@
>  , gtest
>  , lit
>  
> +# The chosen version of LLVM.
> +, chosenLLVMPackages ? let

Just defaulted it to null so they can still override it if they really want to, and moved this and the below to the let block.
