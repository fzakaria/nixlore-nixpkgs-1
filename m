From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 20.0.0-git-2024-12-17 -> 20.0.0-git-2025-01-25
Date: Sun, 26 Jan 2025 13:01:40 +0000
Message-ID: <376724.rc1929767747@nixpkgs.nixlore.dev>
In-Reply-To: <376724.rc1929566717@nixpkgs.nixlore.dev>
References: <376724@nixpkgs.nixlore.dev> <376724.rc1929566717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376724#discussion_r1929767747
X-GitHub-Login: pwaller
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

My bad; I had become confused and thought this patch only applied to LLVM 19 - probably got my wires crossed with the compiler-rt patch. My intent was exactly to not incur a mass rebuild. Now fixed as suggested.
