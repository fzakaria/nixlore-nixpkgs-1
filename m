From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.clang: refactor
Date: Sun, 30 Mar 2025 09:19:27 +0000
Message-ID: <394532.rc2020106539@nixpkgs.nixlore.dev>
In-Reply-To: <394532.patch.18ec40561cfc@nixpkgs.nixlore.dev>
References: <394532@nixpkgs.nixlore.dev> <394532.patch.18ec40561cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394532#discussion_r2020106539
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
> @@ -43,14 +43,13 @@ let
>          # https://reviews.llvm.org/D51899
>          (getVersionFile "clang/gnu-install-dirs.patch")
>        ]
> -      ++ lib.optionals (lib.versionOlder release_version "20") [
> +      ++ lib.optional (lib.versionOlder release_version "20")

Like in https://github.com/NixOS/nixpkgs/pull/394539#discussion_r2020105853, I think if you change this lots of people would want to change it back.
