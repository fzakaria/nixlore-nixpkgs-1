From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 20.0.0-git-2024-12-17 -> 20.0.0-git-2025-01-25
Date: Sat, 25 Jan 2025 20:17:01 +0000
Message-ID: <376724.rc1929603699@nixpkgs.nixlore.dev>
In-Reply-To: <376724.rc1929566717@nixpkgs.nixlore.dev>
References: <376724@nixpkgs.nixlore.dev> <376724.rc1929566717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376724#discussion_r1929603699
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -589,7 +593,10 @@ let
>              ];
>              stripLen = 1;
>              hash = "sha256-1NKej08R9SPlbDY/5b0OKUsHjX07i9brR84yXiPwi7E=";
> -          });
> +          })
> +          ++ lib.optionals (lib.versions.major metadata.release_version == "19") [

> Unless you're certain it doesn't break those builds, I would rather not include that change in this PR; that really seems something which should be done and tested separately.

the patch is currently applied unconditionally so it will be fine. additionally, can move this patch to just below the unconditional section and then will not cause the mass rebuilds.
