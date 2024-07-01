From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python312Packages.libfdt: fix build
Date: Mon, 01 Jul 2024 12:41:45 +0000
Message-ID: <323773.rc1660994343@nixpkgs.nixlore.dev>
In-Reply-To: <323773.rc1660883263@nixpkgs.nixlore.dev>
References: <323773@nixpkgs.nixlore.dev> <323773.rc1660883263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323773#discussion_r1660994343
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dtc/default.nix b/pkgs/development/compilers/dtc/default.nix
> @@ -53,6 +53,12 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://git.kernel.org/pub/scm/utils/dtc/dtc.git/patch/?id=3fbfdd08afd2a7a25b27433f6f5678c0fe694721";
>        hash = "sha256-skK8m1s4xkK6x9AqzxiEK+1uMEmS27dBI1CdEXNFTfU=";
>      })
> +
> +    # pylibfdt: fix get_mem_rsv for newer Python versions
> +    (fetchpatch {
> +      url = "https://github.com/dgibson/dtc/commit/822123856980f84562406cc7bd1d4d6c2b8bc184.patch";

It's already inconsistent — the patch directly above uses the kernel.org repo.
