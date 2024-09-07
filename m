From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.vllm: 0.5.3.post1 -> 0.6.0
Date: Sat, 07 Sep 2024 20:54:57 +0000
Message-ID: <340321.rc1748949204@nixpkgs.nixlore.dev>
In-Reply-To: <340321.rc1748711227@nixpkgs.nixlore.dev>
References: <340321@nixpkgs.nixlore.dev> <340321.rc1748711227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340321#discussion_r1748949204
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -150,23 +183,36 @@ buildPythonPackage rec {
>      ++ lib.optionals cudaSupport [
>        cupy
>        pynvml
> +      torchWithCuda

Indeed, you are right.
My motivation was that the package was defaulting to build with rocm, but the `torch` that it would use would not be the rocm-enabled one.
