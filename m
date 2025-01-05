From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixel: 4.1.0 -> 5.1.1 + Add Update Script
Date: Sun, 05 Jan 2025 05:39:41 +0000
Message-ID: <369124.rc1903200491@nixpkgs.nixlore.dev>
In-Reply-To: <369124.patch.bdd148d1207c@nixpkgs.nixlore.dev>
References: <369124@nixpkgs.nixlore.dev> <369124.patch.bdd148d1207c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369124#discussion_r1903200491
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixel/package.nix b/pkgs/by-name/ni/nixel/package.nix
> @@ -2,22 +2,33 @@
> [...]
> +  clang_16,
>    testers,
>    nixel,
>  }:
> -
> -rustPlatform.buildRustPackage rec {
> +let
> +  clang = clang_16;

A code comment indicating how we know clang 16 is the right version to pin to here would be nice. Would also help someone in the future answer the question of whether that is still the correct version or if the target has moved because of upstream changes.
