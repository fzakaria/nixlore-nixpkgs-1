From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 20.0.0-git-2024-09-16 -> 20.0.0-git-2024-09-22
Date: Wed, 25 Sep 2024 08:33:36 +0000
Message-ID: <343867.rc1774805103@nixpkgs.nixlore.dev>
In-Reply-To: <343867.patch.d55298086a52@nixpkgs.nixlore.dev>
References: <343867@nixpkgs.nixlore.dev> <343867.patch.d55298086a52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343867#discussion_r1774805103
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -483,7 +483,18 @@ let
> [...]
> +          ]
> +          ++
> +            lib.optional (lib.versions.major metadata.release_version == "20")
> +              # Fix for vt_gen, remove during next git bump
> +              # https://github.com/llvm/llvm-project/pull/109817
> +              (
> +                fetchpatch {
> +                  url = "https://github.com/llvm/llvm-project/commit/af97bd22fd75eb84f27b0106ae7a7080dd06669b.patch";

> This commit does not belong to any branch on this repository, and may belong to a fork outside of the repository.

This probably means this isn't a stable URL — I know this is only going to be around for a week, but it's still nice for people to be able to build old Nixpkgs in the future.
