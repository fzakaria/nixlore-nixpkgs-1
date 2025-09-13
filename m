From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix building with llvm
Date: Sat, 13 Sep 2025 16:16:09 +0000
Message-ID: <329995.rc2346814202@nixpkgs.nixlore.dev>
In-Reply-To: <329995.rc2346497210@nixpkgs.nixlore.dev>
References: <329995@nixpkgs.nixlore.dev> <329995.rc2346497210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329995#discussion_r2346814202
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/valgrind/package.nix b/pkgs/by-name/va/valgrind/package.nix
> @@ -47,10 +48,33 @@ stdenv.mkDerivation rec {
> [...]
> +      stdenv = llvmPackages.compiler-rt-no-libc.stdenv.override {
> +        hostPlatform = llvmPackages.compiler-rt-no-libc.stdenv.hostPlatform // {
> +          parsed = {
> +            kernel.name = "none";
> +            inherit (llvmPackages.compiler-rt-no-libc.stdenv.hostPlatform.parsed) cpu;
> +          };
> +          useLLVM = false;
> +        };

I think so, I don't remember since this PR comes from forever ago.
