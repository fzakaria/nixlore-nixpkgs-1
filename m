From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixel: 4.1.0 -> 5.1.1 + Add Update Script
Date: Wed, 08 Jan 2025 11:34:26 +0000
Message-ID: <369124.rc1907045093@nixpkgs.nixlore.dev>
In-Reply-To: <369124.rc1903200491@nixpkgs.nixlore.dev>
References: <369124@nixpkgs.nixlore.dev> <369124.rc1903200491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369124#discussion_r1907045093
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

So I would add a comment to the Nix file here. Something to the effect of "workaround bindgen issue. Fix should be in bindgen version 0.69.2+"
