From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.55 -> 3.1.64
Date: Fri, 12 Jul 2024 19:24:53 +0000
Message-ID: <326633.rc1676371463@nixpkgs.nixlore.dev>
In-Reply-To: <326633.rc1676368626@nixpkgs.nixlore.dev>
References: <326633@nixpkgs.nixlore.dev> <326633.rc1676368626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326633#discussion_r1676371463
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -327,7 +327,11 @@ let
>            )
>            ++ lib.optional (
>              lib.versionAtLeast metadata.release_version "16" && lib.versionOlder metadata.release_version "18"
> -          ) (metadata.getVersionFile "lld/add-table-base.patch");
> +          ) (metadata.getVersionFile "lld/add-table-base.patch")
> +          # backports from LLVM tip-of-tree to latest stable for emscripten
> +          ++ lib.optional (
> +            lib.versionAtLeast metadata.release_version "18"

Looks like the PR for this patch was merged into git so yeah, just change this to only add the patch for 18.
