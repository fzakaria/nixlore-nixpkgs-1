From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix building with llvm
Date: Sat, 13 Sep 2025 12:05:18 +0000
Message-ID: <329995.rc2346497210@nixpkgs.nixlore.dev>
In-Reply-To: <329995.patch.3552edefc035@nixpkgs.nixlore.dev>
References: <329995@nixpkgs.nixlore.dev> <329995.patch.3552edefc035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329995#discussion_r2346497210
X-GitHub-Login: alyssais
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

Why do we need a custom hostPlatform? To disable sanitizers?  Surely there's a better way to do that.
