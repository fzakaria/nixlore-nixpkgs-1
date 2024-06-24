From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.05] klee: make llvmPackages and uclibc overridable
Date: Mon, 24 Jun 2024 04:42:45 +0000
Message-ID: <322101.rc1650325572@nixpkgs.nixlore.dev>
In-Reply-To: <322101.patch.04ffe0a10e4f@nixpkgs.nixlore.dev>
References: <322101@nixpkgs.nixlore.dev> <322101.patch.04ffe0a10e4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322101#discussion_r1650325572
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
> @@ -94,21 +111,26 @@ in stdenv.mkDerivation rec {
> [...]
> +    # Let the user access the chosen uClibc outside the derivation.
> +    uclibc = chosenKleeuClibc;
>    };
>  
>    meta = with lib; {
> -    description = "A symbolic virtual machine built on top of LLVM";
> +    mainProgram = "klee";
> +    description = "Symbolic virtual machine built on top of LLVM";

The conflict was because the "A" at the start of the sentence got removed in a treewide...
