From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.faiss: skip broken distutils branch on aarch64-linux
Date: Thu, 10 Oct 2024 21:25:06 +0000
Message-ID: <347735.rc1796116834@nixpkgs.nixlore.dev>
In-Reply-To: <347735.rc1796047258@nixpkgs.nixlore.dev>
References: <347735@nixpkgs.nixlore.dev> <347735.rc1796047258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347735#discussion_r1796116834
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
> @@ -48,11 +48,16 @@ stdenv.mkDerivation {
> [...]
> +    repo = "faiss";
> +    rev = "refs/tags/v${version}";
>      hash = "sha256-P8TynU6jz5NbcWLdI7n4LX5Gdz0Ks72bmOzQ3LGjQCQ=";
>    };
>  
> +  postPatch = lib.optionalString pythonSupport ''
> +    substituteInPlace faiss/python/loader.py \
> +      --replace-fail "import numpy.distutils.cpuinfo" "return False"

Sure, I had observed this, but didn't think that it was too much of an issue.
Your idea is indeed better.
I pushed it.
