From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Fri, 03 Jan 2025 18:42:23 +0000
Message-ID: <369283.rc1902065658@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.c47a2a8ac726@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.c47a2a8ac726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1902065658
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typst/package.nix b/pkgs/by-name/ty/typst/package.nix
> @@ -8,72 +8,77 @@
> [...]
>  
> -rustPlatform.buildRustPackage rec {
> -  pname = "typst";
> -  version = "0.12.0";
> +    src = fetchFromGitHub {
> +      owner = "typst";
> +      repo = "typst";
> +      rev = "refs/tags/v${version}";

use `tag = "v${version}";`
