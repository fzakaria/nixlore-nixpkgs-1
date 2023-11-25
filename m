From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_git: remove
Date: Sat, 25 Nov 2023 22:11:06 +0000
Message-ID: <269994.rc1405245072@nixpkgs.nixlore.dev>
In-Reply-To: <269994.patch.b84c55eba8ca@nixpkgs.nixlore.dev>
References: <269994@nixpkgs.nixlore.dev> <269994.patch.b84c55eba8ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269994#discussion_r1405245072
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/llvm/default.nix b/pkgs/development/compilers/llvm/git/llvm/default.nix
> @@ -1,423 +0,0 @@
> [...]
> -, runCommand
> -, fetchpatch
> -, cmake
> -, darwin
> -, ninja
> -, python3
> -, libffi
> -, enableGoldPlugin ? (!stdenv.isDarwin && !stdenv.targetPlatform.isWasi)

This is `enableGoldPlugin ? libbfd.hasPluginAPI` in 15 because https://github.com/nixos/nixpkgs/commit/b9a9dfc3d4596825d98bb87b7f488ff1a5d765f1 wasn't ported to git
