From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.textnets: fix build on darwin, python312Packages.blis: fallback to generic architecure when needed
Date: Fri, 14 Feb 2025 21:31:51 +0000
Message-ID: <382088.rc1956741972@nixpkgs.nixlore.dev>
In-Reply-To: <382088.patch.0c87981c32d0@nixpkgs.nixlore.dev>
References: <382088@nixpkgs.nixlore.dev> <382088.patch.0c87981c32d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382088#discussion_r1956741972
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blis/default.nix b/pkgs/development/python-modules/blis/default.nix
> @@ -58,11 +62,19 @@ buildPythonPackage rec {
> [...]
>      homepage = "https://github.com/explosion/cython-blis";
> -    license = licenses.bsd3;
> -    maintainers = with maintainers; [ nickcao ];
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ nickcao ];
> +    badPlatforms = [
> +      # error: [Errno 2] No such file or directory: '/build/source/blis/_src/make/linux-cortexa57.jsonl'
> +      "aarch64-linux"

Try setting `BLIS_ARCH="generic"`

Ref: https://github.com/explosion/cython-blis?tab=readme-ov-file#a-installing-with-generic-arch-support
